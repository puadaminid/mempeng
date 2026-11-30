/// A focus or break timer computed from wall-clock timestamps, not from a
/// ticking counter, so it stays correct after the app is backgrounded or
/// killed (mitigation for timers dying in the background).
class FocusClock {
  const FocusClock({
    required this.startedAt,
    required this.duration,
    this.pausedTotal = Duration.zero,
    this.pausedAt,
  });

  final DateTime startedAt;
  final Duration duration;
  final Duration pausedTotal;
  final DateTime? pausedAt;

  bool get isPaused => pausedAt != null;

  Duration elapsed(DateTime now) {
    final pausedNow = pausedAt == null
        ? Duration.zero
        : now.difference(pausedAt!);
    final e = now.difference(startedAt) - pausedTotal - pausedNow;
    return e.isNegative ? Duration.zero : e;
  }

  Duration remaining(DateTime now) {
    final r = duration - elapsed(now);
    return r.isNegative ? Duration.zero : r;
  }

  bool isFinished(DateTime now) => remaining(now) == Duration.zero;

  /// When the timer ran (or will run) out, ignoring how late it is now.
  /// Lets a series catch up from the real end times after the app slept.
  DateTime get endedAt => isPaused
      ? endsAt(pausedAt!)
      : startedAt.add(duration + pausedTotal);

  /// When the timer will end if it keeps running from [now].
  DateTime endsAt(DateTime now) => now.add(remaining(now));

  FocusClock pause(DateTime now) => isPaused
      ? this
      : FocusClock(
          startedAt: startedAt,
          duration: duration,
          pausedTotal: pausedTotal,
          pausedAt: now,
        );

  FocusClock resume(DateTime now) => !isPaused
      ? this
      : FocusClock(
          startedAt: startedAt,
          duration: duration,
          pausedTotal: pausedTotal + now.difference(pausedAt!),
        );

  Map<String, Object?> toJson() => {
    'startedAt': startedAt.toIso8601String(),
    'durationSec': duration.inSeconds,
    'pausedTotalSec': pausedTotal.inSeconds,
    'pausedAt': pausedAt?.toIso8601String(),
  };

  static FocusClock fromJson(Map<String, Object?> j) => FocusClock(
    startedAt: DateTime.parse(j['startedAt'] as String),
    duration: Duration(seconds: j['durationSec'] as int),
    pausedTotal: Duration(seconds: (j['pausedTotalSec'] as int?) ?? 0),
    pausedAt: j['pausedAt'] == null
        ? null
        : DateTime.parse(j['pausedAt'] as String),
  );
}

String formatClock(Duration d) {
  final total = d.inSeconds;
  final m = (total ~/ 60).toString().padLeft(2, '0');
  final s = (total % 60).toString().padLeft(2, '0');
  return '$m:$s';
}
