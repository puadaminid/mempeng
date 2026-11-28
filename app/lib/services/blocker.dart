import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// supported: Android. comingSoon: iOS (waiting for Apple's entitlement).
/// unavailable: laptop (web), where a browser cannot mute other apps.
enum BlockerSupport { supported, comingSoon, unavailable }

/// Bridge to the native "Mode Blokir Distraksi".
///
/// Android (Kotlin, MainActivity.kt): switches Do Not Disturb to
/// alarms-only for the session and restores the user's previous setting
/// afterwards, also via an alarm if the app is not reopened.
///
/// iOS: not implemented yet. Per the risk mitigation, the first iOS
/// release ships without blocking while the Family Controls entitlement is
/// pending; every call here is a safe no-op on iOS.
class Blocker {
  Blocker([MethodChannel? channel])
    : _channel = channel ?? const MethodChannel('mempeng/blocker');

  final MethodChannel _channel;

  BlockerSupport get support => kIsWeb
      ? BlockerSupport.unavailable
      : defaultTargetPlatform == TargetPlatform.android
      ? BlockerSupport.supported
      : BlockerSupport.comingSoon;

  Future<bool> hasPermission() => _call<bool>('hasPermission', false);

  /// Opens the system screen where the user grants access.
  Future<void> requestPermission() => _call<void>('requestPermission', null);

  /// Mutes notifications until [endsAt]. Returns false if not permitted.
  Future<bool> start(DateTime endsAt) => _call<bool>('start', false, {
    'endAtMillis': endsAt.millisecondsSinceEpoch,
  });

  /// Emergency unlock and normal end both land here. Must never fail.
  Future<void> stop() => _call<void>('stop', null);

  Future<T> _call<T>(String method, T fallback, [Object? args]) async {
    if (support != BlockerSupport.supported) return fallback;
    try {
      final r = await _channel.invokeMethod<T>(method, args);
      return r ?? fallback;
    } on PlatformException {
      return fallback;
    } on MissingPluginException {
      return fallback;
    }
  }
}
