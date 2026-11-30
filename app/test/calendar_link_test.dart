import 'package:flutter_test/flutter_test.dart';
import 'package:mempeng/domain/calendar_link.dart';

void main() {
  test('all-day event spans one date', () {
    final u = googleCalendarLink(
      title: 'Rapat tim',
      details: 'Bahas target',
      at: DateTime(2026, 12, 31),
      hasTime: false,
    );
    expect(u.host, 'calendar.google.com');
    expect(u.queryParameters['action'], 'TEMPLATE');
    expect(u.queryParameters['text'], 'Rapat tim');
    expect(u.queryParameters['details'], 'Bahas target');
    expect(u.queryParameters['dates'], '20261231/20270101');
  });

  test('timed event lasts 30 minutes', () {
    final u = googleCalendarLink(
      title: 'x',
      at: DateTime(2026, 12, 3, 23, 45),
      hasTime: true,
    );
    expect(u.queryParameters['dates'], '20261203T234500/20261204T001500');
    expect(u.queryParameters.containsKey('details'), isFalse);
  });
}
