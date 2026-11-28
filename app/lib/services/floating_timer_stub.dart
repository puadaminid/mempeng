import 'floating_frame.dart';

/// Phones and tests: no floating window. The laptop (web) version is in
/// floating_timer_web.dart.
class FloatingTimer {
  FloatingFrame? Function()? frameSource;
  void Function()? onTick;
  void Function(bool paused)? onPauseToggle;

  bool get supported => false;
  bool get isOpen => false;
  void prepare() {}
  Future<bool> open() async => false;
  void close() {}
}
