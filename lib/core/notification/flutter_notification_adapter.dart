
import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'notification_adapter.dart';
import 'notification_request.dart';

final class FlutterNotificationAdapter implements NotificationAdapter {
  static bool _tzInitialized = false;

  final FlutterLocalNotificationsPlugin _plugin;
  final String channelId;
  final String channelName;
  final String channelDescription;
  final String defaultIcon;

  FlutterNotificationAdapter(
      this._plugin, {
        this.channelId = 'app_notifications',
        this.channelName = 'App Notifications',
        this.channelDescription = 'General app notifications',
        this.defaultIcon = '@mipmap/ic_launcher',
      });

  @override
  Future<void> initialize() async {
    if (!_tzInitialized) {
      tz.initializeTimeZones();
      _tzInitialized = true;
    }

    final settings = InitializationSettings(
      android: AndroidInitializationSettings(defaultIcon),
      iOS: const DarwinInitializationSettings(),
    );

    await _plugin.initialize(settings: settings);

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await android?.createNotificationChannel(
      AndroidNotificationChannel(
        channelId,
        channelName,
        description: channelDescription,
        importance: Importance.max,
      ),
    );
  }

  @override
  Future<void> show(NotificationRequest request) async {
    await _plugin.show(
      id: request.id,
      title: request.title,
      body: request.body,
      notificationDetails: _buildNotificationDetails(request),
      payload: jsonEncode(request.payload.toJson()),
    );
  }

  @override
  Future<void> schedule(NotificationRequest request) async {
    final schedule = request.schedule;

    if (schedule == null) {
      throw ArgumentError(
        'NotificationRequest.schedule must not be null.',
      );
    }

    await _plugin.zonedSchedule(
      id: request.id,
      title: request.title,
      body: request.body,
      scheduledDate: tz.TZDateTime.from(
        schedule.dateTime,
        tz.local,
      ),
      notificationDetails: _buildNotificationDetails(request),
      payload: jsonEncode(request.payload.toJson()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: null,
    );
  }

  @override
  Future<void> cancel(int id) async {
    await _plugin.cancel(id: id);
  }

  @override
  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  NotificationDetails _buildNotificationDetails(
      NotificationRequest request,
      ) {
    final android = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      playSound: request.useSystemSound,
    );

    final ios = DarwinNotificationDetails(
      presentSound: request.useSystemSound,
    );

    return NotificationDetails(
      android: android,
      iOS: ios,
    );
  }
}
