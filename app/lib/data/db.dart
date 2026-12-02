import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../core/dates.dart';
import '../domain/rules.dart';

part 'db.g.dart';

/// A task. `topDate` set means it is one of that day's top-3 (Pareto).
/// `important`/`urgent` null means not yet sorted in the Eisenhower Matrix.
class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get outcome => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('open'))();
  BoolColumn get important => boolean().nullable()();
  BoolColumn get urgent => boolean().nullable()();
  TextColumn get topDate => text().nullable()();
  BoolColumn get isFrog => boolean().withDefault(const Constant(false))();
  TextColumn get ifWhen => text().nullable()();
  TextColumn get thenAction => text().nullable()();
  DateTimeColumn get remindAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get doneAt => dateTime().nullable()();

  /// Sub title shown when the note is opened (schema v2).
  TextColumn get detail => text().nullable()();

  /// Date for a scheduled note (Eisenhower "schedule"). When
  /// [scheduleHasTime] is false only the date part matters (schema v2).
  DateTimeColumn get scheduledAt => dateTime().nullable()();
  BoolColumn get scheduleHasTime =>
      boolean().withDefault(const Constant(false))();
}

class FocusSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get taskId => integer().nullable()();
  IntColumn get plannedMin => integer()();
  IntColumn get breakMin => integer()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
  BoolColumn get emergencyUnlock =>
      boolean().withDefault(const Constant(false))();
}

class Reflections extends Table {
  TextColumn get date => text()();
  IntColumn get topDone => integer()();
  IntColumn get topChosen => integer()();
  IntColumn get focusMin => integer()();
  IntColumn get sessionsDone => integer()();
  IntColumn get sessionsStarted => integer()();
  TextColumn get improveNote => text().withDefault(const Constant(''))();
  DateTimeColumn get savedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {date};
}

class TopLimitReached implements Exception {
  const TopLimitReached();
}

@DriftDatabase(tables: [Tasks, FocusSessions, Reflections])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'mempeng',
              // Laptop (web/PWA) version: SQLite compiled to WebAssembly,
              // stored in the browser on this computer only.
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Notes redesign: existing titles stay, sub title and date start
        // empty.
        await m.addColumn(tasks, tasks.detail);
        await m.addColumn(tasks, tasks.scheduledAt);
        await m.addColumn(tasks, tasks.scheduleHasTime);
      }
    },
  );

  // ---------- tasks ----------

  /// Open tasks not picked for today.
  Stream<List<Task>> watchInbox() {
    return (select(tasks)
          ..where((t) => t.status.equals('open') & t.topDate.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// Today's top tasks, frog first.
  Stream<List<Task>> watchTop(String day) {
    return (select(tasks)
          ..where(
            (t) => t.topDate.equals(day) & t.status.isNotValue('archived'),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.isFrog),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  /// Notes in the "Dijadwalkan" category that have a date, for the
  /// built-in calendar. Done notes stay (shown struck through).
  Stream<List<Task>> watchScheduled() {
    return (select(tasks)
          ..where(
            (t) =>
                t.scheduledAt.isNotNull() &
                t.important.equals(true) &
                t.urgent.equals(false) &
                t.status.isNotValue('archived'),
          )
          ..orderBy([
            (t) => OrderingTerm.asc(t.scheduledAt),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  /// Adds a note straight into "Dijadwalkan" on [at] (from the calendar).
  Future<int> addScheduledNote(
    String title, {
    String? detail,
    required DateTime at,
    bool hasTime = false,
    DateTime? now,
  }) {
    return into(tasks).insert(
      TasksCompanion.insert(
        title: title.trim(),
        detail: Value(_clean(detail)),
        createdAt: now ?? DateTime.now(),
        important: const Value(true),
        urgent: const Value(false),
        scheduledAt: Value(at),
        scheduleHasTime: Value(hasTime),
      ),
    );
  }

  Future<List<Task>> topFor(String day) =>
      (select(tasks)..where(
            (t) => t.topDate.equals(day) & t.status.isNotValue('archived'),
          ))
          .get();

  Future<Task?> taskById(int id) =>
      (select(tasks)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> addTask(String title, {String? detail, DateTime? now}) {
    return into(tasks).insert(
      TasksCompanion.insert(
        title: title.trim(),
        detail: Value(_clean(detail)),
        createdAt: now ?? DateTime.now(),
      ),
    );
  }

  /// Edits a note's title and sub title. An empty title is ignored.
  Future<void> editNote(int id, {required String title, String? detail}) {
    final t = title.trim();
    return (update(tasks)..where((x) => x.id.equals(id))).write(
      TasksCompanion(
        title: t.isEmpty ? const Value.absent() : Value(t),
        detail: Value(_clean(detail)),
      ),
    );
  }

  /// Sets the note's category (an Eisenhower quadrant); null clears it.
  Future<void> setCategory(int id, Quadrant? q) {
    final (important, urgent) = switch (q) {
      Quadrant.doNow => (true, true),
      Quadrant.schedule => (true, false),
      Quadrant.delegate => (false, true),
      Quadrant.drop => (false, false),
      null => (null, null),
    };
    return (update(tasks)..where((x) => x.id.equals(id))).write(
      TasksCompanion(important: Value(important), urgent: Value(urgent)),
    );
  }

  /// Sets or clears the scheduled date of a note.
  Future<void> setSchedule(int id, DateTime? at, {bool hasTime = false}) {
    return (update(tasks)..where((x) => x.id.equals(id))).write(
      TasksCompanion(
        scheduledAt: Value(at),
        scheduleHasTime: Value(at != null && hasTime),
      ),
    );
  }

  Future<void> sortTask(
    int id, {
    required bool important,
    required bool urgent,
  }) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(important: Value(important), urgent: Value(urgent)),
    );
  }

  /// Picks a task as one of today's top tasks. Throws [TopLimitReached]
  /// when the day already has [maxTopPerDay] tasks.
  Future<void> pickTop(int id, String day) async {
    await transaction(() async {
      final current = await topFor(day);
      if (current.any((t) => t.id == id)) return;
      if (!canAddTop(current.length)) throw const TopLimitReached();
      await (update(tasks)..where((t) => t.id.equals(id))).write(
        TasksCompanion(topDate: Value(day)),
      );
    });
  }

  /// Returns a task to the inbox.
  Future<void> unpickTop(int id) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      const TasksCompanion(topDate: Value(null), isFrog: Value(false)),
    );
  }

  /// Marks one top task as the day's frog; at most one frog per day.
  Future<void> setFrog(int id, String day, bool value) async {
    await transaction(() async {
      if (value) {
        await (update(tasks)..where((t) => t.topDate.equals(day))).write(
          const TasksCompanion(isFrog: Value(false)),
        );
      }
      await (update(tasks)..where((t) => t.id.equals(id))).write(
        TasksCompanion(isFrog: Value(value)),
      );
    });
  }

  static String? _clean(String? s) =>
      (s == null || s.trim().isEmpty) ? null : s.trim();

  Future<void> savePlan(
    int id, {
    String? outcome,
    String? ifWhen,
    String? thenAction,
    DateTime? remindAt,
  }) {
    const clean = _clean;
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        outcome: Value(clean(outcome)),
        ifWhen: Value(clean(ifWhen)),
        thenAction: Value(clean(thenAction)),
        remindAt: Value(remindAt),
      ),
    );
  }

  Future<void> setDone(int id, bool done, {DateTime? now}) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        status: Value(done ? 'done' : 'open'),
        doneAt: Value(done ? (now ?? DateTime.now()) : null),
      ),
    );
  }

  Future<void> deleteTask(int id) =>
      (delete(tasks)..where((t) => t.id.equals(id))).go();

  /// Unfinished top tasks from earlier days go back to the inbox; they do
  /// not automatically become priorities again.
  Future<int> rollover(String today) {
    return (update(tasks)..where(
          (t) =>
              t.status.equals('open') &
              t.topDate.isNotNull() &
              t.topDate.isSmallerThanValue(today),
        ))
        .write(
          const TasksCompanion(topDate: Value(null), isFrog: Value(false)),
        );
  }

  // ---------- sessions ----------

  Future<int> startSession({
    int? taskId,
    required int plannedMin,
    required int breakMin,
    required DateTime startedAt,
  }) {
    return into(focusSessions).insert(
      FocusSessionsCompanion.insert(
        taskId: Value(taskId),
        plannedMin: plannedMin,
        breakMin: breakMin,
        startedAt: startedAt,
      ),
    );
  }

  Future<void> endSession(
    int id, {
    required bool completed,
    bool emergency = false,
    DateTime? at,
  }) {
    return (update(focusSessions)..where((s) => s.id.equals(id))).write(
      FocusSessionsCompanion(
        endedAt: Value(at ?? DateTime.now()),
        completed: Value(completed),
        emergencyUnlock: Value(emergency),
      ),
    );
  }

  Stream<List<FocusSession>> watchSessionsOn(String day) {
    final start = DateTime.parse(day);
    final end = start.add(const Duration(days: 1));
    return (select(focusSessions)..where(
          (s) =>
              s.startedAt.isBiggerOrEqualValue(start) &
              s.startedAt.isSmallerThanValue(end),
        ))
        .watch();
  }

  // ---------- reflections ----------

  Future<Reflection?> reflectionFor(String day) =>
      (select(reflections)..where((r) => r.date.equals(day))).getSingleOrNull();

  Future<void> saveReflection(String day, DailyMetrics m, String note) {
    return into(reflections).insertOnConflictUpdate(
      ReflectionsCompanion.insert(
        date: day,
        topDone: m.topDone,
        topChosen: m.topChosen,
        focusMin: m.focusMinutes,
        sessionsDone: m.sessionsDone,
        sessionsStarted: m.sessionsStarted,
        improveNote: Value(note.trim()),
        savedAt: DateTime.now(),
      ),
    );
  }

  /// The most recent "improve tomorrow" note before [day].
  Future<Reflection?> lastReflectionBefore(String day) =>
      (select(reflections)
            ..where((r) => r.date.isSmallerThanValue(day))
            ..orderBy([(r) => OrderingTerm.desc(r.date)])
            ..limit(1))
          .getSingleOrNull();

  String today() => dayKey(DateTime.now());
}
