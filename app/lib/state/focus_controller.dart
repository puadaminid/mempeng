import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db.dart';
import '../domain/focus_clock.dart';
import '../l10n/app_localizations.dart';
import '../services/blocker.dart';
import 'providers.dart';

enum FocusPhase { focus, focusDone, breakTime, breakDone }

class FocusState {
  const FocusState({
    required this.phase,
    required this.sessionId,
    required this.clock,
    required this.focusMin,
    required this.breakMin,
    this.taskId,
    this.taskTitle,
    this.blocking = false,
    this.round = 1,
    this.rounds = 1,
  });

  final FocusPhase phase;
  final int sessionId;
  final FocusClock clock;
  final int focusMin;
  final int breakMin;
  final int? taskId;
  final String? taskTitle;
  final bool blocking;

  /// Which focus session of the series is running (1-based).
  final int round;

  /// How many focus + break sessions the user chose to run in a row.
  final int rounds;

  /// More than one session: focus and break follow each other on their own.
  bool get isSeries => rounds > 1;
  bool get isLastRound => round >= rounds;

  FocusState copyWith({
    FocusPhase? phase,
    FocusClock? clock,
    bool? blocking,
    int? sessionId,
    int? round,
  }) => FocusState(
    phase: phase ?? this.phase,
    sessionId: sessionId ?? this.sessionId,
    clock: clock ?? this.clock,
    focusMin: focusMin,
    breakMin: breakMin,
    taskId: taskId,
    taskTitle: taskTitle,
    blocking: blocking ?? this.blocking,
    round: round ?? this.round,
    rounds: rounds,
  );

  Map<String, Object?> toJson() => {
    'phase': phase.name,
    'sessionId': sessionId,
    'clock': clock.toJson(),
    'focusMin': focusMin,
    'breakMin': breakMin,
    'taskId': taskId,
    'taskTitle': taskTitle,
    'blocking': blocking,
    'round': round,
    'rounds': rounds,
  };

  static FocusState fromJson(Map<String, Object?> j) => FocusState(
    phase: FocusPhase.values.byName(j['phase'] as String),
    sessionId: j['sessionId'] as int,
    clock: FocusClock.fromJson((j['clock'] as Map).cast<String, Object?>()),
    focusMin: j['focusMin'] as int,
    breakMin: j['breakMin'] as int,
    taskId: j['taskId'] as int?,
    taskTitle: j['taskTitle'] as String?,
    blocking: (j['blocking'] as bool?) ?? false,
    round: (j['round'] as int?) ?? 1,
    rounds: (j['rounds'] as int?) ?? 1,
  );
}

/// Runs one Pomodoro cycle: focus → (done) → break → (done), or a series
/// of N cycles where focus and break follow each other automatically.
///
/// The active cycle is persisted with its start timestamp, so the app can
/// be killed and reopened without losing or miscounting a session.
class FocusController extends Notifier<FocusState?> {
  static const _key = 'activeFocus';

  AppDatabase get _db => ref.read(dbProvider);
  Blocker get _blocker => ref.read(blockerProvider);
  DateTime _now() => ref.read(clockProvider)();

  /// Strings for notifications raised from [tick]; set by the screen.
  AppLocalizations? _l;
  void useStrings(AppLocalizations l) => _l = l;

  @override
  FocusState? build() {
    final raw = ref.read(prefsProvider).getString(_key);
    if (raw == null) return null;
    try {
      return FocusState.fromJson(
        (jsonDecode(raw) as Map).cast<String, Object?>(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _save(FocusState? s) async {
    state = s;
    final p = ref.read(prefsProvider);
    s == null
        ? await p.remove(_key)
        : await p.setString(_key, jsonEncode(s.toJson()));
  }

  Future<void> start(AppLocalizations l, {Task? task}) async {
    if (state != null) return;
    final settings = ref.read(settingsProvider);
    final first = await _focusRound(
      l,
      FocusState(
        phase: FocusPhase.focus,
        sessionId: 0,
        clock: FocusClock(startedAt: _now(), duration: Duration.zero),
        focusMin: settings.focusMin,
        breakMin: settings.breakMin,
        taskId: task?.id,
        taskTitle: task?.title,
        rounds: settings.rounds,
      ),
      at: _now(),
      round: 1,
    );
    await _save(first);
  }

  /// Opens focus session [round] of [base]'s series, starting at [at]. [at]
  /// can lie in the past when a series is caught up after the app slept;
  /// alerts and blocking are then only set up if the session still runs.
  Future<FocusState> _focusRound(
    AppLocalizations l,
    FocusState base, {
    required DateTime at,
    required int round,
  }) async {
    final settings = ref.read(settingsProvider);
    final now = _now();
    final id = await _db.startSession(
      taskId: base.taskId,
      plannedMin: base.focusMin,
      breakMin: base.breakMin,
      startedAt: at,
    );
    final clock = FocusClock(
      startedAt: at,
      duration: Duration(minutes: base.focusMin),
    );
    final endsAt = clock.endsAt(now);
    var blocking = false;
    if (endsAt.isAfter(now)) {
      await _scheduleFocusEnd(
        l,
        endsAt,
        breakMin: base.isSeries ? base.breakMin : null,
      );
      if (settings.blockEnabled && await _blocker.hasPermission()) {
        blocking = await _blocker.start(endsAt);
      }
    }
    return base.copyWith(
      phase: FocusPhase.focus,
      sessionId: id,
      clock: clock,
      blocking: blocking,
      round: round,
    );
  }

  /// In a series the break end is scheduled together with the focus end,
  /// so a phone still rings when the app sleeps in the background.
  Future<void> _scheduleFocusEnd(
    AppLocalizations l,
    DateTime endsAt, {
    int? breakMin,
  }) async {
    final alerts = ref.read(alertsProvider);
    final tone = ref.read(settingsProvider).tone;
    await alerts.scheduleFocusEnd(
      endsAt,
      tone,
      title: l.notifFocusEndTitle,
      body: l.notifFocusEndBody,
    );
    if (breakMin != null) {
      await alerts.scheduleBreakEnd(
        endsAt.add(Duration(minutes: breakMin)),
        tone,
        title: l.notifBreakEndTitle,
        body: l.notifBreakEndBody,
      );
    }
  }

  bool _ticking = false;

  /// Advances the phase when the clock has run out. Called every second by
  /// the focus screen and on app resume. In a series, focus and break hand
  /// over to each other on their own; after a long sleep it catches up
  /// through every phase that ended meanwhile.
  Future<void> tick() async {
    if (_ticking) return;
    _ticking = true;
    try {
      for (var i = 0; i < 64; i++) {
        if (!await _advance()) break;
      }
    } finally {
      _ticking = false;
    }
  }

  /// One phase step. Returns true if the phase changed.
  Future<bool> _advance() async {
    final s = state;
    if (s == null) return false;
    final now = _now();
    if (!s.clock.isFinished(now)) return false;
    final l = _l;
    final rawEnd = s.clock.endedAt;
    final endedAt = rawEnd.isAfter(now) ? now : rawEnd;
    // Ring in the page only if the end just happened (not after reopening
    // the laptop hours later).
    final fresh = now.difference(endedAt) < const Duration(minutes: 2);
    final tone = ref.read(settingsProvider).tone;
    final alerts = ref.read(alertsProvider);
    if (s.phase == FocusPhase.focus) {
      if (fresh && l != null) {
        alerts.ringPhaseEnd(
          tone,
          focus: true,
          title: l.notifFocusEndTitle,
          body: l.notifFocusEndBody,
        );
      }
      await _db.endSession(s.sessionId, completed: true, at: endedAt);
      if (s.blocking) await _blocker.stop();
      if (s.isSeries && l != null) {
        // Break follows on its own; no 30-second repeat needed.
        await alerts.acknowledgeFocusEnd();
        await _save(
          s.copyWith(
            phase: FocusPhase.breakTime,
            clock: FocusClock(
              startedAt: endedAt,
              duration: Duration(minutes: s.breakMin),
            ),
            blocking: false,
          ),
        );
      } else {
        await _save(s.copyWith(phase: FocusPhase.focusDone, blocking: false));
      }
      return true;
    }
    if (s.phase == FocusPhase.breakTime) {
      if (fresh && l != null) {
        alerts.ringPhaseEnd(
          tone,
          focus: false,
          title: l.notifBreakEndTitle,
          body: l.notifBreakEndBody,
        );
      }
      if (s.isSeries && !s.isLastRound && l != null) {
        await _save(await _focusRound(l, s, at: endedAt, round: s.round + 1));
      } else {
        await _save(s.copyWith(phase: FocusPhase.breakDone));
      }
      return true;
    }
    return false;
  }

  Future<void> pause() async {
    final s = state;
    if (s == null || s.clock.isPaused) return;
    await ref.read(alertsProvider).cancelSessionAlerts();
    await _save(s.copyWith(clock: s.clock.pause(_now())));
  }

  Future<void> resume(AppLocalizations l) async {
    final s = state;
    if (s == null || !s.clock.isPaused) return;
    final now = _now();
    final clock = s.clock.resume(now);
    final endsAt = clock.endsAt(now);
    final tone = ref.read(settingsProvider).tone;
    final alerts = ref.read(alertsProvider);
    if (s.phase == FocusPhase.focus) {
      await _scheduleFocusEnd(
        l,
        endsAt,
        breakMin: s.isSeries ? s.breakMin : null,
      );
      if (s.blocking) await _blocker.start(endsAt);
    } else if (s.phase == FocusPhase.breakTime) {
      await alerts.scheduleBreakEnd(
        endsAt,
        tone,
        title: l.notifBreakEndTitle,
        body: l.notifBreakEndBody,
      );
    }
    await _save(s.copyWith(clock: clock));
  }

  /// Emergency unlock: always works, ends blocking at once. The session is
  /// recorded as not completed, without any penalty.
  Future<void> emergencyUnlock() async {
    final s = state;
    await _blocker.stop();
    await ref.read(alertsProvider).cancelSessionAlerts();
    if (s != null && s.phase == FocusPhase.focus) {
      await _db.endSession(
        s.sessionId,
        completed: false,
        emergency: true,
        at: _now(),
      );
    }
    await _save(null);
  }

  Future<void> acknowledgeEnd() =>
      ref.read(alertsProvider).acknowledgeFocusEnd();

  Future<void> startBreak(AppLocalizations l) async {
    final s = state;
    if (s == null) return;
    await ref.read(alertsProvider).acknowledgeFocusEnd();
    final now = _now();
    final clock = FocusClock(
      startedAt: now,
      duration: Duration(minutes: s.breakMin),
    );
    await ref
        .read(alertsProvider)
        .scheduleBreakEnd(
          clock.endsAt(now),
          ref.read(settingsProvider).tone,
          title: l.notifBreakEndTitle,
          body: l.notifBreakEndBody,
        );
    await _save(s.copyWith(phase: FocusPhase.breakTime, clock: clock));
  }

  /// In a series, skipping a break goes straight to the next focus session.
  Future<void> skipBreak(AppLocalizations l) async {
    final s = state;
    if (s == null) return;
    await ref.read(alertsProvider).cancelSessionAlerts();
    if (s.isSeries && !s.isLastRound) {
      await _save(await _focusRound(l, s, at: _now(), round: s.round + 1));
    } else {
      await _save(s.copyWith(phase: FocusPhase.breakDone));
    }
  }

  Future<void> markTaskDone() async {
    final id = state?.taskId;
    if (id != null) await _db.setDone(id, true);
  }

  /// Leaves the cycle (after it ended, or to stop a running focus session
  /// without the emergency flag).
  Future<void> finish() async {
    final s = state;
    await ref.read(alertsProvider).cancelSessionAlerts();
    if (s != null && s.phase == FocusPhase.focus) {
      await _blocker.stop();
      await _db.endSession(s.sessionId, completed: false, at: _now());
    }
    await _save(null);
  }

  /// Starts the next focus session on the same task.
  Future<void> next(AppLocalizations l) async {
    final s = state;
    final task = s?.taskId == null ? null : await _db.taskById(s!.taskId!);
    await _save(null);
    await start(l, task: task?.status == 'open' ? task : null);
  }
}

final focusProvider = NotifierProvider<FocusController, FocusState?>(
  FocusController.new,
);
