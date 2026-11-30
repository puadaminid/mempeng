import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/dates.dart';
import '../data/db.dart';
import '../domain/rules.dart';
import '../features/methods/method.dart';
import '../services/blocker.dart';
import '../services/floating_timer.dart';
import '../services/notifications.dart';

final dbProvider = Provider<AppDatabase>((ref) => throw UnimplementedError());
final prefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(),
);
final alertsProvider = Provider<LocalAlerts>((ref) => LocalAlerts());
final blockerProvider = Provider<Blocker>((ref) => Blocker());
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// The current local day key. Refreshed when the app resumes so the
/// screens roll over at midnight.
class TodayKey extends Notifier<String> {
  @override
  String build() => dayKey(ref.read(clockProvider)());

  void refresh() {
    final k = dayKey(ref.read(clockProvider)());
    if (k != state) {
      state = k;
      ref.read(dbProvider).rollover(k);
    }
  }
}

final todayProvider = NotifierProvider<TodayKey, String>(TodayKey.new);

final inboxProvider = StreamProvider<List<Task>>(
  (ref) => ref.watch(dbProvider).watchInbox(),
);

final topProvider = StreamProvider<List<Task>>(
  (ref) => ref.watch(dbProvider).watchTop(ref.watch(todayProvider)),
);

final sessionsTodayProvider = StreamProvider<List<FocusSession>>(
  (ref) => ref.watch(dbProvider).watchSessionsOn(ref.watch(todayProvider)),
);

final metricsProvider = Provider<DailyMetrics>((ref) {
  final top = ref.watch(topProvider).value ?? const [];
  final sessions = ref.watch(sessionsTodayProvider).value ?? const [];
  return DailyMetrics.compute(
    topDoneFlags: top.map((t) => t.status == 'done'),
    sessions: sessions
        .where((s) => s.endedAt != null)
        .map(
          (s) => SessionLike(plannedMin: s.plannedMin, completed: s.completed),
        ),
  );
});

final methodsProvider = FutureProvider<List<Method>>((ref) async {
  final raw = await rootBundle.loadString('assets/methods/id.json');
  final list = jsonDecode(raw) as List<dynamic>;
  return list.map((e) => Method.fromJson(e as Map<String, dynamic>)).toList();
});

// ---------------- settings ----------------

/// Upper bound for the session-count picker.
const maxRounds = 8;

class AppSettings {
  const AppSettings({
    this.focusMin = 25,
    this.breakMin = 5,
    this.rounds = 1,
    this.tone = ChimeTone.bell,
    this.morningMinute,
    this.eveningMinute,
    this.blockEnabled = true,
    this.seenIntros = const {},
    this.darkMode = true,
  });

  final int focusMin;
  final int breakMin;

  /// Pomodoro sessions run back to back (focus + break each).
  final int rounds;
  final ChimeTone tone;
  final int? morningMinute;
  final int? eveningMinute;
  final bool blockEnabled;
  final Set<String> seenIntros;

  /// Dark is the default look; light stays available in Settings.
  final bool darkMode;

  AppSettings copyWith({
    int? focusMin,
    int? breakMin,
    int? rounds,
    ChimeTone? tone,
    int? Function()? morningMinute,
    int? Function()? eveningMinute,
    bool? blockEnabled,
    Set<String>? seenIntros,
    bool? darkMode,
  }) => AppSettings(
    focusMin: focusMin ?? this.focusMin,
    breakMin: breakMin ?? this.breakMin,
    rounds: rounds ?? this.rounds,
    tone: tone ?? this.tone,
    morningMinute: morningMinute != null ? morningMinute() : this.morningMinute,
    eveningMinute: eveningMinute != null ? eveningMinute() : this.eveningMinute,
    blockEnabled: blockEnabled ?? this.blockEnabled,
    seenIntros: seenIntros ?? this.seenIntros,
    darkMode: darkMode ?? this.darkMode,
  );
}

class SettingsController extends Notifier<AppSettings> {
  SharedPreferences get _p => ref.read(prefsProvider);

  @override
  AppSettings build() {
    final p = ref.read(prefsProvider);
    return AppSettings(
      focusMin: p.getInt('focusMin') ?? 25,
      breakMin: p.getInt('breakMin') ?? 5,
      rounds: (p.getInt('rounds') ?? 1).clamp(1, maxRounds),
      tone: ChimeTone.values.asNameMap()[p.getString('tone')] ?? ChimeTone.bell,
      morningMinute: p.getInt('morningMinute'),
      eveningMinute: p.getInt('eveningMinute'),
      blockEnabled: p.getBool('blockEnabled') ?? true,
      seenIntros: (p.getStringList('seenIntros') ?? const []).toSet(),
      darkMode: p.getBool('darkMode') ?? true,
    );
  }

  Future<void> setFocusMin(int v) async {
    state = state.copyWith(focusMin: v);
    await _p.setInt('focusMin', v);
  }

  Future<void> setBreakMin(int v) async {
    state = state.copyWith(breakMin: v);
    await _p.setInt('breakMin', v);
  }

  Future<void> setRounds(int v) async {
    state = state.copyWith(rounds: v);
    await _p.setInt('rounds', v);
  }

  Future<void> setTone(ChimeTone v) async {
    state = state.copyWith(tone: v);
    await _p.setString('tone', v.name);
  }

  Future<void> setBlockEnabled(bool v) async {
    state = state.copyWith(blockEnabled: v);
    await _p.setBool('blockEnabled', v);
  }

  Future<void> setMorning(int? minute) async {
    state = state.copyWith(morningMinute: () => minute);
    minute == null
        ? await _p.remove('morningMinute')
        : await _p.setInt('morningMinute', minute);
  }

  Future<void> setEvening(int? minute) async {
    state = state.copyWith(eveningMinute: () => minute);
    minute == null
        ? await _p.remove('eveningMinute')
        : await _p.setInt('eveningMinute', minute);
  }

  Future<void> setDarkMode(bool v) async {
    state = state.copyWith(darkMode: v);
    await _p.setBool('darkMode', v);
  }

  Future<void> markIntroSeen(String methodId) async {
    final s = {...state.seenIntros, methodId};
    state = state.copyWith(seenIntros: s);
    await _p.setStringList('seenIntros', s.toList());
  }
}

final settingsProvider = NotifierProvider<SettingsController, AppSettings>(
  SettingsController.new,
);

/// Laptop: the small always-on-top timer window (no-op elsewhere).
final floatingTimerProvider = Provider<FloatingTimer>((ref) => FloatingTimer());

/// Laptop: the Google Calendar to embed (a Gmail address or an embed link).
/// Stored on this device only.
class CalendarSource extends Notifier<String?> {
  @override
  String? build() => ref.read(prefsProvider).getString('calendarSrc');

  Future<void> set(String? value) async {
    state = value;
    final p = ref.read(prefsProvider);
    value == null
        ? await p.remove('calendarSrc')
        : await p.setString('calendarSrc', value);
  }
}

final calendarSourceProvider = NotifierProvider<CalendarSource, String?>(
  CalendarSource.new,
);

/// Turns what the user typed into a Google Calendar embed URL (agenda view),
/// or null if it is neither a Gmail-style address nor a Google Calendar link.
Uri? calendarEmbedUrl(String? input) {
  final v = input?.trim() ?? '';
  if (v.isEmpty) return null;
  if (v.startsWith('https://calendar.google.com/')) {
    final u = Uri.tryParse(v);
    return u?.host == 'calendar.google.com' ? u : null;
  }
  if (RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v)) {
    return Uri.https('calendar.google.com', '/calendar/embed', {
      'src': v,
      'mode': 'AGENDA',
      'showTitle': '0',
      'showPrint': '0',
      'showTabs': '0',
      'showCalendars': '0',
      'showTz': '0',
    });
  }
  return null;
}
