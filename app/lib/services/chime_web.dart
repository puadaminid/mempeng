import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Laptop (web) version: plays the soft tone in the page and shows a
/// browser notification while the Mempeng window is open.
class PageChime {
  Future<void> requestPermission() async {
    try {
      if (web.Notification.permission == 'default') {
        await web.Notification.requestPermission().toDart;
      }
    } catch (_) {}
  }

  void ring({
    required String file,
    required String title,
    required String body,
  }) {
    if (file.isNotEmpty) {
      try {
        final a = web.HTMLAudioElement()
          ..src = 'assets/assets/sounds/$file.wav'
          ..volume = 0.6;
        a.play();
      } catch (_) {}
    }
    try {
      if (web.Notification.permission == 'granted') {
        web.Notification(
          title,
          web.NotificationOptions(body: body, silent: true),
        );
      }
    } catch (_) {}
  }
}
