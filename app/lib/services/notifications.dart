import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'chime_stub.dart' if (dart.library.js_interop) 'chime_web.dart';

/// Which soft tone plays at the end of a focus session.
enum ChimeTone { bell, wood, vibrateOnly }

class NotificationIds {
  static const focusEnd = 1;
  static const focusEndRepeat = 2;
  static const breakEnd = 3;
  static const morning = 10;
  static const evening = 11;
  static int ifThen(int taskId) => 1000 + taskId;
}

/// Local notifications only. Nothing leaves the device.
class LocalAlerts {
  final _plugin = FlutterLocalNotificationsPlugin();
  final _page = PageChime();
  bool _ready = false;
  Timer? _repeat;

  /// Scheduled reminders (morning, evening, if–then) need the phone's
  /// notification system. The laptop (web) version only rings while open.
  bool get supportsScheduledReminders => !kIsWeb;

  Future<void> init() async {
    if (_ready || kIsWeb) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  Future<void> requestPermissions() async {
    if (kIsWeb) return _page.requestPermission();
    if (!_ready) return;
    if (defaultTargetPlatform == TargetPlatform.android) {
      final a = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await a?.requestNotificationsPermission();
      await a?.requestExactAlarmsPermission();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, sound: true);
    }
  }

  /// Session-end alerts use the alarm audio stream on Android so they are
  /// still heard while Mode Blokir (Do Not Disturb, alarms only) is on.
  NotificationDetails _chime(ChimeTone tone, {required bool light}) {
    final file = light
        ? 'mempeng_wood'
        : (tone == ChimeTone.wood ? 'mempeng_wood' : 'mempeng_bell');
    final silent = tone == ChimeTone.vibrateOnly;
    final channel = silent ? 'session_vibrate' : 'session_$file';
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channel,
        silent ? 'Akhir sesi (getar)' : 'Akhir sesi',
        channelDescription: 'Nada pelan saat sesi fokus atau jeda selesai',
        importance: Importance.high,
        priority: Priority.high,
        playSound: !silent,
        sound: silent ? null : RawResourceAndroidNotificationSound(file),
        audioAttributesUsage: AudioAttributesUsage.alarm,
        category: AndroidNotificationCategory.alarm,
        enableVibration: true,
        vibrationPattern: Int64List.fromList([0, 180]),
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentSound: !silent,
        sound: silent ? null : '$file.wav',
      ),
    );
  }

  static const _reminder = NotificationDetails(
    android: AndroidNotificationDetails(
      'reminders',
      'Pengingat',
      channelDescription: 'Pengingat pagi, malam, dan rencana jika–maka',
    ),
    iOS: DarwinNotificationDetails(),
  );

  Future<void> _at(
    int id,
    DateTime when,
    String title,
    String body,
    NotificationDetails details, {
    DateTimeComponents? repeat,
  }) async {
    if (!_ready) return;
    try {
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: tz.TZDateTime.from(when, tz.local),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        title: title,
        body: body,
        matchDateTimeComponents: repeat,
      );
    } catch (_) {
      // Exact alarms not permitted: fall back to inexact rather than fail.
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: tz.TZDateTime.from(when, tz.local),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: title,
        body: body,
        matchDateTimeComponents: repeat,
      );
    }
  }

  /// Soft tone at the end, repeated once 30 seconds later if not acknowledged.
  Future<void> scheduleFocusEnd(
    DateTime at,
    ChimeTone tone, {
    required String title,
    required String body,
  }) async {
    if (!_ready) return; // laptop: rung by ringPhaseEnd instead
    await _at(
      NotificationIds.focusEnd,
      at,
      title,
      body,
      _chime(tone, light: false),
    );
    await _at(
      NotificationIds.focusEndRepeat,
      at.add(const Duration(seconds: 30)),
      title,
      body,
      _chime(tone, light: false),
    );
  }

  Future<void> scheduleBreakEnd(
    DateTime at,
    ChimeTone tone, {
    required String title,
    required String body,
  }) async {
    if (!_ready) return;
    await _at(
      NotificationIds.breakEnd,
      at,
      title,
      body,
      _chime(tone, light: true),
    );
  }

  /// Called by the app when a phase ends while it is open. Phones already
  /// have a scheduled notification, so this only rings on the laptop.
  void ringPhaseEnd(
    ChimeTone tone, {
    required bool focus,
    required String title,
    required String body,
  }) {
    if (!kIsWeb) return;
    final file = !focus || tone == ChimeTone.wood
        ? 'mempeng_wood'
        : 'mempeng_bell';
    final silent = tone == ChimeTone.vibrateOnly;
    void ring() => silent
        ? _page.ring(file: '', title: title, body: body)
        : _page.ring(file: file, title: title, body: body);
    ring();
    _repeat?.cancel();
    if (focus) _repeat = Timer(const Duration(seconds: 30), ring);
  }

  Future<void> cancelSessionAlerts() async {
    _repeat?.cancel();
    if (!_ready) return;
    await _plugin.cancel(id: NotificationIds.focusEnd);
    await _plugin.cancel(id: NotificationIds.focusEndRepeat);
    await _plugin.cancel(id: NotificationIds.breakEnd);
  }

  /// Stops the 30-second repeat once the user has seen the end screen.
  Future<void> acknowledgeFocusEnd() async {
    _repeat?.cancel();
    if (!_ready) return;
    await _plugin.cancel(id: NotificationIds.focusEndRepeat);
  }

  Future<void> setDaily(
    int id,
    int? minuteOfDay,
    String title,
    String body,
  ) async {
    if (!_ready) return;
    await _plugin.cancel(id: id);
    if (minuteOfDay == null) return;
    final now = tz.TZDateTime.now(tz.local);
    var when = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      minuteOfDay ~/ 60,
      minuteOfDay % 60,
    );
    if (!when.isAfter(now)) when = when.add(const Duration(days: 1));
    await _at(
      id,
      when,
      title,
      body,
      _reminder,
      repeat: DateTimeComponents.time,
    );
  }

  Future<void> setIfThen(
    int taskId,
    DateTime? at,
    String title,
    String body,
  ) async {
    if (!_ready) return;
    await _plugin.cancel(id: NotificationIds.ifThen(taskId));
    if (at == null || !at.isAfter(DateTime.now())) return;
    await _at(NotificationIds.ifThen(taskId), at, title, body, _reminder);
  }
}
