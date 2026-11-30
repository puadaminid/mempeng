import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mempeng/data/db.dart';
import 'package:mempeng/l10n/app_localizations_id.dart';
import 'package:mempeng/state/focus_controller.dart';
import 'package:mempeng/state/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  late DateTime now;
  late AppDatabase db;
  late ProviderContainer c;
  final l = AppLocalizationsId();

  Future<void> setUpWith(Map<String, Object> prefsValues) async {
    // The web/test build has no native blocker.
    SharedPreferences.setMockInitialValues({
      'blockEnabled': false,
      ...prefsValues,
    });
    final prefs = await SharedPreferences.getInstance();
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 11, 30, 9);
    c = ProviderContainer(
      overrides: [
        prefsProvider.overrideWithValue(prefs),
        dbProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    c.read(focusProvider.notifier).useStrings(l);
  }

  tearDown(() async {
    c.dispose();
    await db.close();
  });

  FocusState state() => c.read(focusProvider)!;
  Future<void> tick() => c.read(focusProvider.notifier).tick();

  test('2 sessions: focus → break → focus → break, then done', () async {
    await setUpWith({'rounds': 2});
    await c.read(focusProvider.notifier).start(l);
    expect(state().phase, FocusPhase.focus);
    expect((state().round, state().rounds), (1, 2));

    now = now.add(const Duration(minutes: 25));
    await tick();
    expect(state().phase, FocusPhase.breakTime);

    now = now.add(const Duration(minutes: 5));
    await tick();
    expect(state().phase, FocusPhase.focus);
    expect(state().round, 2);

    now = now.add(const Duration(minutes: 25));
    await tick();
    expect(state().phase, FocusPhase.breakTime);

    now = now.add(const Duration(minutes: 5));
    await tick();
    expect(state().phase, FocusPhase.breakDone);
    expect(state().isLastRound, isTrue);

    final sessions = await db.select(db.focusSessions).get();
    expect(sessions, hasLength(2));
    expect(sessions.every((s) => s.completed), isTrue);
    expect(sessions.last.startedAt, DateTime(2026, 11, 30, 9, 30));
  });

  test('catches up every phase after the laptop slept', () async {
    await setUpWith({'rounds': 3});
    await c.read(focusProvider.notifier).start(l);
    now = now.add(const Duration(hours: 3));
    await tick();
    expect(state().phase, FocusPhase.breakDone);
    expect(state().round, 3);
    expect(await db.select(db.focusSessions).get(), hasLength(3));
  });

  test('skipping a break starts the next focus session', () async {
    await setUpWith({'rounds': 2});
    await c.read(focusProvider.notifier).start(l);
    now = now.add(const Duration(minutes: 25));
    await tick();
    await c.read(focusProvider.notifier).skipBreak(l);
    expect(state().phase, FocusPhase.focus);
    expect(state().round, 2);
  });

  test('1 session keeps the classic flow (break started by hand)', () async {
    await setUpWith({});
    await c.read(focusProvider.notifier).start(l);
    now = now.add(const Duration(minutes: 25));
    await tick();
    expect(state().phase, FocusPhase.focusDone);
    expect(state().isSeries, isFalse);
  });
}
