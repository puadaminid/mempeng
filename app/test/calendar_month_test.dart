import 'package:flutter_test/flutter_test.dart';
import 'package:mempeng/domain/calendar_month.dart';

void main() {
  test('December 2026 grid starts on Monday and covers whole weeks', () {
    final g = monthGrid(DateTime(2026, 12));
    expect(g.first, DateTime(2026, 11, 30)); // Monday
    expect(g.last, DateTime(2027, 1, 3)); // Sunday
    expect(g.length % 7, 0);
    expect(g.where((d) => d.month == 12).length, 31);
  });

  test('a month starting on Monday has no leading days', () {
    final g = monthGrid(DateTime(2027, 2)); // 1 Feb 2027 is a Monday
    expect(g.first, DateTime(2027, 2, 1));
    expect(g.length, 28);
  });

  test('groupByDay ignores the time and skips undated items', () {
    final items = [
      DateTime(2026, 12, 3, 9, 30),
      null,
      DateTime(2026, 12, 3),
      DateTime(2026, 12, 4, 23, 59),
    ];
    final m = groupByDay<DateTime?>(items, (d) => d);
    expect(m[DateTime(2026, 12, 3)]!.length, 2);
    expect(m[DateTime(2026, 12, 4)]!.length, 1);
    expect(m.length, 2);
  });
}
