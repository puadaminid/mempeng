/// What the small floating timer window shows.
class FloatingFrame {
  const FloatingFrame({
    required this.time,
    this.label,
    this.status,
    this.light = false,
    this.paused = false,
  });

  final String time;
  final String? label;
  final String? status;
  final bool light;
  final bool paused;
}
