/// Pure product rules from the PRD, kept free of Flutter so they are easy
/// to unit test.
library;

/// Pareto 80/20: at most three top tasks per day.
const int maxTopPerDay = 3;

/// Initial daily targets from the PRD (assumptions, shown to the user only).
const int targetFocusMinutes = 75;
const int targetTopDone = 2;

bool canAddTop(int currentCount) => currentCount < maxTopPerDay;

enum Quadrant { doNow, schedule, delegate, drop }

Quadrant? quadrantOf(bool? important, bool? urgent) {
  if (important == null || urgent == null) return null;
  if (important && urgent) return Quadrant.doNow;
  if (important) return Quadrant.schedule;
  if (urgent) return Quadrant.delegate;
  return Quadrant.drop;
}

class SessionLike {
  const SessionLike({required this.plannedMin, required this.completed});
  final int plannedMin;
  final bool completed;
}

class DailyMetrics {
  const DailyMetrics({
    required this.topChosen,
    required this.topDone,
    required this.focusMinutes,
    required this.sessionsStarted,
    required this.sessionsDone,
  });

  final int topChosen;
  final int topDone;
  final int focusMinutes;
  final int sessionsStarted;
  final int sessionsDone;

  /// Share of started sessions that ran to the end, 0..1.
  double get completionRate =>
      sessionsStarted == 0 ? 0 : sessionsDone / sessionsStarted;

  static DailyMetrics compute({
    required Iterable<bool> topDoneFlags,
    required Iterable<SessionLike> sessions,
  }) {
    final flags = topDoneFlags.toList();
    final list = sessions.toList();
    final done = list.where((s) => s.completed).toList();
    return DailyMetrics(
      topChosen: flags.length,
      topDone: flags.where((d) => d).length,
      focusMinutes: done.fold(0, (sum, s) => sum + s.plannedMin),
      sessionsStarted: list.length,
      sessionsDone: done.length,
    );
  }
}
