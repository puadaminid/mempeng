import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mempeng/data/db.dart';
import 'package:mempeng/domain/rules.dart';

void main() {
  late AppDatabase db;
  const day = '2026-11-28';

  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('a fourth top task is refused', () async {
    final ids = [for (var i = 0; i < 4; i++) await db.addTask('t$i')];
    for (final id in ids.take(3)) {
      await db.pickTop(id, day);
    }
    expect(() => db.pickTop(ids[3], day), throwsA(isA<TopLimitReached>()));
    expect((await db.topFor(day)).length, maxTopPerDay);
  });

  test('only one frog per day', () async {
    final a = await db.addTask('a');
    final b = await db.addTask('b');
    await db.pickTop(a, day);
    await db.pickTop(b, day);
    await db.setFrog(a, day, true);
    await db.setFrog(b, day, true);
    final top = await db.topFor(day);
    expect(top.where((t) => t.isFrog).map((t) => t.id), [b]);
  });

  test('unfinished priorities go back to the inbox the next day', () async {
    final a = await db.addTask('a');
    final b = await db.addTask('b');
    await db.pickTop(a, day);
    await db.pickTop(b, day);
    await db.setFrog(a, day, true);
    await db.setDone(b, true);
    await db.rollover('2026-11-29');
    final ta = await db.taskById(a);
    final tb = await db.taskById(b);
    expect(ta!.topDate, isNull);
    expect(ta.isFrog, isFalse);
    expect(tb!.topDate, day, reason: 'done tasks keep their history');
    expect((await db.watchInbox().first).map((t) => t.id), [a]);
  });

  test('plan fields are trimmed and blanks become null', () async {
    final a = await db.addTask('  Revisi bab 3  ');
    await db.savePlan(
      a,
      outcome: ' Bab 3 terkirim ',
      ifWhen: '  ',
      thenAction: 'buka file',
    );
    final t = await db.taskById(a);
    expect(t!.title, 'Revisi bab 3');
    expect(t.outcome, 'Bab 3 terkirim');
    expect(t.ifWhen, isNull);
    expect(t.thenAction, 'buka file');
  });

  test('sessions and reflection', () async {
    final start = DateTime(2026, 11, 28, 8);
    final s1 = await db.startSession(
      plannedMin: 25,
      breakMin: 5,
      startedAt: start,
    );
    final s2 = await db.startSession(
      plannedMin: 25,
      breakMin: 5,
      startedAt: start.add(const Duration(hours: 1)),
    );
    await db.endSession(s1, completed: true);
    await db.endSession(s2, completed: false, emergency: true);
    final sessions = await db.watchSessionsOn(day).first;
    expect(sessions.length, 2);
    expect(sessions.where((s) => s.emergencyUnlock).length, 1);

    final m = DailyMetrics.compute(
      topDoneFlags: const [true],
      sessions: sessions.map(
        (s) => SessionLike(plannedMin: s.plannedMin, completed: s.completed),
      ),
    );
    await db.saveReflection(day, m, '  taruh HP di kamar lain ');
    await db.saveReflection(day, m, 'versi kedua');
    expect((await db.reflectionFor(day))!.improveNote, 'versi kedua');
    expect((await db.lastReflectionBefore('2026-11-29'))!.focusMin, 25);
  });

  test('notes keep a sub title and can be edited', () async {
    final id = await db.addTask(' Laporan ', detail: ' bab 2 ');
    var t = (await db.taskById(id))!;
    expect(t.title, 'Laporan');
    expect(t.detail, 'bab 2');
    await db.editNote(id, title: 'Laporan akhir', detail: '');
    t = (await db.taskById(id))!;
    expect(t.title, 'Laporan akhir');
    expect(t.detail, isNull);
    await db.editNote(id, title: '  ', detail: 'x');
    expect((await db.taskById(id))!.title, 'Laporan akhir');
  });

  test(
    'category maps to the Eisenhower quadrant and schedule is stored',
    () async {
      final id = await db.addTask('Rapat');
      await db.setCategory(id, Quadrant.schedule);
      var t = (await db.taskById(id))!;
      expect(quadrantOf(t.important, t.urgent), Quadrant.schedule);
      await db.setSchedule(id, DateTime(2026, 12, 3, 9, 30), hasTime: true);
      t = (await db.taskById(id))!;
      expect(t.scheduledAt, DateTime(2026, 12, 3, 9, 30));
      expect(t.scheduleHasTime, isTrue);
      await db.setCategory(id, null);
      t = (await db.taskById(id))!;
      expect(t.important, isNull);
      expect(t.urgent, isNull);
    },
  );

  test('calendar shows dated notes in Dijadwalkan only', () async {
    final a = await db.addTask('Rapat');
    await db.setCategory(a, Quadrant.schedule);
    await db.setSchedule(a, DateTime(2026, 12, 3, 9, 30), hasTime: true);
    final b = await db.addScheduledNote(
      'Bayar listrik',
      at: DateTime(2026, 12, 2),
    );
    final c = await db.addTask('Tanpa tanggal');
    await db.setCategory(c, Quadrant.schedule);
    final d = await db.addTask('Pindah kategori');
    await db.setCategory(d, Quadrant.schedule);
    await db.setSchedule(d, DateTime(2026, 12, 5));
    await db.setCategory(d, Quadrant.doNow);

    final shown = await db.watchScheduled().first;
    expect(shown.map((t) => t.id), [b, a]);
    // A note added from the calendar is also in the inbox.
    final inbox = await db.watchInbox().first;
    expect(inbox.map((t) => t.id), contains(b));
    final t = (await db.taskById(b))!;
    expect(quadrantOf(t.important, t.urgent), Quadrant.schedule);
    expect(t.scheduleHasTime, isFalse);
  });
}
