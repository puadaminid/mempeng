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
  });

  final FocusPhase phase;
  final int sessionId;
  final FocusClock clock;
  final int focusMin;
  final int breakMin;
  final int? taskId;
  final String? taskTitle;
  final bool blocking;

  FocusState copyWith({FocusPhase? phase, FocusClock? clock, bool? blocking}) =>
      FocusState(
        phase: phase ?? this.phase,
        sessionId: sessionId,
        clock: clock ?? this.clock,
        focusMin: focusMin,
        breakMin: breakMin,
        taskId: taskId,
        taskTitle: taskTitle,
        blocking: blocking ?? this.blocking,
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
  );
}

/// Runs one Pomodoro cycle: focus → (done) → break → (done).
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
    final now = _now();
    final id = await _db.startSession(
      taskId: task?.id,
      plannedMin: settings.focusMin,
      breakMin: settings.breakMin,
      startedAt: now,
    );
    final clock = FocusClock(
      startedAt: now,
      duration: Duration(minutes: settings.focusMin),
    );
    final endsAt = clock.endsAt(now);
    await ref
        .read(alertsProvider)
        .scheduleFocusEnd(
          endsAt,
          settings.tone,
          title: l.notifFocusEndTitle,
          body: l.notifFocusEndBody,
        );
    var blocking = false;
    if (settings.blockEnabled && await _blocker.hasPermission()) {
      blocking = await _blocker.start(endsAt);
    }
    await _save(
      FocusState(
        phase: FocusPhase.focus,
        sessionId: id,
        clock: clock,
        focusMin: settings.focusMin,
        breakMin: settings.breakMin,
        taskId: task?.id,
        taskTitle: task?.title,
        blocking: blocking,
      ),
    );
  }

  /// Advances the phase when the clock has run out. Called every second by
  /// the focus screen and on app resume.
  Future<void> tick() async {
    final s = state;
    if (s == null) return;
    final now = _now();
    if (!s.clock.isFinished(now)) return;
    final l = _l;
    final endedAt = s.clock.endsAt(s.clock.pausedAt ?? now);
    // Ring in the page only if the end just happened (not after reopening
    // the laptop hours later).
    final fresh = now.difference(endedAt) < const Duration(minutes: 2);
    final tone = ref.read(settingsProvider).tone;
    if (s.phase == FocusPhase.focus) {
      if (fresh && l != null) {
        ref
            .read(alertsProvider)
            .ringPhaseEnd(
              tone,
              focus: true,
              title: l.notifFocusEndTitle,
              body: l.notifFocusEndBody,
            );
      }
      await _db.endSession(
        s.sessionId,
        completed: true,
        at: endedAt.isAfter(now) ? now : endedAt,
      );
      if (s.blocking) await _blocker.stop();
      await _save(s.copyWith(phase: FocusPhase.focusDone, blocking: false));
    } else if (s.phase == FocusPhase.breakTime) {
      if (fresh && l != null) {
        ref
            .read(alertsProvider)
            .ringPhaseEnd(
              tone,
              focus: false,
              title: l.notifBreakEndTitle,
              body: l.notifBreakEndBody,
            );
      }
      await _save(s.copyWith(phase: FocusPhase.breakDone));
    }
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
      await alerts.scheduleFocusEnd(
        endsAt,
        tone,
        title: l.notifFocusEndTitle,
        body: l.notifFocusEndBody,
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

  Future<void> skipBreak() async {
    final s = state;
    if (s == null) return;
    await ref.read(alertsProvider).cancelSessionAlerts();
    await _save(s.copyWith(phase: FocusPhase.breakDone));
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
