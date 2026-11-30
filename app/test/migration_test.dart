import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mempeng/data/db.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  test('v1 notes survive the upgrade with empty sub title and date', () async {
    // A database as version 1 left it.
    final raw = sqlite3.openInMemory();
    raw.execute('''
      CREATE TABLE tasks (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL, outcome TEXT,
        status TEXT NOT NULL DEFAULT 'open',
        important INTEGER, urgent INTEGER, top_date TEXT,
        is_frog INTEGER NOT NULL DEFAULT 0,
        if_when TEXT, then_action TEXT, remind_at INTEGER,
        created_at INTEGER NOT NULL, done_at INTEGER);
      INSERT INTO tasks (title, important, urgent, created_at)
        VALUES ('Catatan lama', 1, 0, 1764460800);
      PRAGMA user_version = 1;
    ''');
    final db = AppDatabase(NativeDatabase.opened(raw));
    final t = (await db.select(db.tasks).get()).single;
    expect(t.title, 'Catatan lama');
    expect(t.important, isTrue);
    expect(t.urgent, isFalse);
    expect(t.detail, isNull);
    expect(t.scheduledAt, isNull);
    expect(t.scheduleHasTime, isFalse);
    await db.close();
  });
}
