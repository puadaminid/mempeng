/// Plain date maths for the built-in calendar. Weeks start on Monday,
/// as is usual in Indonesia.
library;

/// The date part only (local midnight).
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// The days shown for [month]: whole weeks from the Monday on or before the
/// 1st to the Sunday on or after the last day (4 to 6 rows).
List<DateTime> monthGrid(DateTime month) {
  final first = DateTime(month.year, month.month, 1);
  final last = DateTime(month.year, month.month + 1, 0);
  final start = DateTime(first.year, first.month, 1 - (first.weekday - 1));
  final end = DateTime(last.year, last.month, last.day + (7 - last.weekday));
  return [
    for (
      var d = start;
      !d.isAfter(end);
      d = DateTime(d.year, d.month, d.day + 1)
    )
      d,
  ];
}

/// Groups items by the date part of [dateOf], keeping their order.
Map<DateTime, List<T>> groupByDay<T>(
  Iterable<T> items,
  DateTime? Function(T) dateOf,
) {
  final out = <DateTime, List<T>>{};
  for (final item in items) {
    final at = dateOf(item);
    if (at == null) continue;
    (out[dateOnly(at)] ??= []).add(item);
  }
  return out;
}
