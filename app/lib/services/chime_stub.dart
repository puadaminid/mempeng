/// Phones play the session-end tone through scheduled notifications, so
/// there is nothing to do here.
class PageChime {
  Future<void> requestPermission() async {}
  void ring({
    required String file,
    required String title,
    required String body,
  }) {}
}
