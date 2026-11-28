import 'package:flutter_test/flutter_test.dart';
import 'package:mempeng/domain/focus_clock.dart';
import 'package:mempeng/domain/rules.dart';

void main() {
  test('max three top tasks per day', () {
    expect(canAddTop(0), isTrue);
    expect(canAddTop(2), isTrue);
    expect(canAddTop(3), isFalse);
  });

  test('quadrants', () {
    expect(quadrantOf(null, true), isNull);
    expect(quadrantOf(true, true), Quadrant.doNow);
    expect(quadrantOf(true, false), Quadrant.schedule);
    expect(quadrantOf(false, true), Quadrant.delegate);
    expect(quadrantOf(false, false), Quadrant.drop);
  });

  test('metrics count only completed sessions as focus minutes', () {
    final m = DailyMetrics.compute(
      topDoneFlags: [true, false, true],
      sessions: const [
        SessionLike(plannedMin: 25, completed: true),
        SessionLike(plannedMin: 25, completed: false),
        SessionLike(plannedMin: 50, completed: true),
      ],
    );
    expect(m.topChosen, 3);
    expect(m.topDone, 2);
    expect(m.focusMinutes, 75);
    expect(m.sessionsStarted, 3);
    expect(m.sessionsDone, 2);
    expect(m.completionRate, closeTo(2 / 3, 1e-9));
  });

  group('FocusClock', () {
    final t0 = DateTime(2026, 11, 28, 8);
    const d = Duration(minutes: 25);

    test('remaining follows wall clock (survives backgrounding)', () {
      final c = FocusClock(startedAt: t0, duration: d);
      expect(
        c.remaining(t0.add(const Duration(minutes: 10))),
        const Duration(minutes: 15),
      );
      expect(c.isFinished(t0.add(const Duration(minutes: 30))), isTrue);
      expect(c.remaining(t0.add(const Duration(hours: 2))), Duration.zero);
    });

    test('pause stops time; resume continues', () {
      var c = FocusClock(startedAt: t0, duration: d);
      c = c.pause(t0.add(const Duration(minutes: 5)));
      expect(
        c.remaining(t0.add(const Duration(minutes: 50))),
        const Duration(minutes: 20),
      );
      c = c.resume(t0.add(const Duration(minutes: 50)));
      expect(
        c.remaining(t0.add(const Duration(minutes: 60))),
        const Duration(minutes: 10),
      );
      expect(
        c.endsAt(t0.add(const Duration(minutes: 60))),
        t0.add(const Duration(minutes: 70)),
      );
    });

    test('json round trip', () {
      final c = FocusClock(
        startedAt: t0,
        duration: d,
      ).pause(t0.add(const Duration(minutes: 1)));
      final r = FocusClock.fromJson(c.toJson());
      expect(
        r.remaining(t0.add(const Duration(minutes: 9))),
        c.remaining(t0.add(const Duration(minutes: 9))),
      );
      expect(r.isPaused, isTrue);
    });

    test('formatClock', () {
      expect(formatClock(const Duration(minutes: 21, seconds: 48)), '21:48');
      expect(formatClock(Duration.zero), '00:00');
    });
  });
}
