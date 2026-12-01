import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mempeng/app.dart';
import 'package:mempeng/data/db.dart';
import 'package:mempeng/state/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Lets real database I/O finish between frames.
Future<void> settleIo(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  testWidgets(
    'capture → pick top → focus shows only the timer → emergency unlock',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'seenIntros': [
          'pareto',
          'eat-the-frog',
          'pomodoro',
          'eisenhower',
          'implementation-intentions',
        ],
      });
      final prefs = await SharedPreferences.getInstance();
      final db = AppDatabase(NativeDatabase.memory());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            prefsProvider.overrideWithValue(prefs),
            dbProvider.overrideWithValue(db),
            // Frozen clock so the timer reads exactly 25:00.
            clockProvider.overrideWithValue(() => DateTime(2026, 11, 28, 8)),
          ],
          child: const MempengApp(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Belum ada prioritas hari ini'), findsOneWidget);

      // Capture in the inbox.
      await tester.tap(find.text('Inbox').last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField).first,
        'Revisi bab 3 skripsi',
      );
      await tester.enterText(find.byType(TextField).last, 'Metode penelitian');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.text('Revisi bab 3 skripsi'), findsOneWidget);
      // Only the title shows; tapping it reveals the sub title.
      expect(find.text('Metode penelitian'), findsNothing);
      await tester.tap(find.text('Revisi bab 3 skripsi'));
      await tester.pumpAndSettle();
      expect(find.text('Metode penelitian'), findsOneWidget);
      // The category dropdown sets the Eisenhower quadrant.
      await tester.tap(find.text('Kategori'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Prioritas').last);
      await tester.pumpAndSettle();
      expect(find.text('Prioritas'), findsOneWidget);

      // Pick it as today's top task; the first pick becomes the frog.
      await tester.tap(find.text('Hari ini').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pilih 20% teratas'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Checkbox).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Selesai'));
      await tester.pumpAndSettle();
      expect(find.text('frog ⓘ'), findsOneWidget);

      // Start focus: the screen shows the timer and nothing else.
      await tester.tap(find.text('Mulai fokus: frog'));
      await settleIo(tester);
      expect(find.text('25:00'), findsOneWidget);
      expect(find.text('Buka darurat'), findsOneWidget); // in tree, invisible
      final opacity = tester.widget<AnimatedOpacity>(
        find
            .ancestor(
              of: find.text('Buka darurat'),
              matching: find.byType(AnimatedOpacity),
            )
            .first,
      );
      expect(opacity.opacity, 0);

      // One touch reveals the controls; emergency unlock ends the session.
      await tester.tapAt(const Offset(200, 200));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('Buka darurat'));
      await settleIo(tester);
      await tester.pumpAndSettle();
      expect(find.text('25:00'), findsNothing);

      final sessions = await db.select(db.focusSessions).get();
      expect(sessions.single.emergencyUnlock, isTrue);
      expect(sessions.single.completed, isFalse);

      // Method library keeps original names.
      await tester.tap(find.text('Metode').last);
      await settleIo(tester);
      expect(find.text('Implementation Intentions'), findsOneWidget);
      await tester.tap(find.text('Implementation Intentions'));
      await tester.pumpAndSettle();
      expect(find.text('Apa itu?'), findsOneWidget);

      // Unmount so drift's stream queries are cancelled before the test ends.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    },
  );

  testWidgets('laptop width shows every feature on one page', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prefsProvider.overrideWithValue(prefs),
          dbProvider.overrideWithValue(db),
        ],
        child: const MempengApp(),
      ),
    );
    await settleIo(tester);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Satu titik fokus'), findsOneWidget);
    expect(find.text('Belum ada prioritas hari ini'), findsOneWidget); // tasks
    expect(find.textContaining('Inbox kosong'), findsOneWidget); // tasks
    expect(find.text('Pomodoro'), findsOneWidget); // timer on the main page
    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('Tulis jurnal hari ini'), findsOneWidget); // journal
    expect(find.byTooltip('Bulan berikutnya'), findsOneWidget);
    expect(
      find.textContaining('Belum ada catatan Dijadwalkan'),
      findsOneWidget,
    );
    expect(find.text('Kata motivasi'), findsOneWidget);
    expect(find.text('Metode'), findsOneWidget); // header button

    // Starting focus keeps the main page; the timer runs inline.
    await tester.tap(find.text('Mulai fokus'));
    await settleIo(tester);
    // Compact card: icon buttons with tooltips.
    expect(find.byTooltip('Hentikan sesi'), findsOneWidget);
    expect(find.byTooltip('Jeda'), findsOneWidget);
    expect(find.text('Catat tugas…'), findsOneWidget); // still on main page
    await tester.tap(find.byTooltip('Hentikan sesi'));
    await settleIo(tester);
    expect(find.text('Mulai fokus'), findsOneWidget);

    // Capturing in the inbox panel appears without changing tabs.
    await tester.enterText(find.byType(TextField).first, 'Siapkan slide rapat');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await settleIo(tester);
    expect(find.text('Siapkan slide rapat'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
