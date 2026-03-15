import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

/// Handles push notifications via FCM and local notifications
class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationChannel(
    'kaizen_sprint_channel',
    'Sprint Notifications',
    description: 'Notifications for sprint deadlines and updates',
    importance: Importance.high,
  );

  /// Call once at app startup
  static Future<void> initialise() async {
    // Request permission
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Android local notification setup
    await _local
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _local.initialize(initSettings);

    // Handle foreground FCM messages
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification != null) {
        _local.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              _channel.id,
              _channel.name,
              channelDescription: _channel.description,
              importance: Importance.high,
              priority: Priority.high,
            ),
          ),
        );
      }
    });

    // Print FCM token for testing
    final token = await messaging.getToken();
    debugPrint('[NotificationService] FCM Token: $token');
  }

  /// Show a local notification immediately — used for sprint deadline warnings
  static Future<void> showSprintDeadlineNotification({
    required String sprintTitle,
    required int daysLeft,
  }) async {
    await _local.show(
      sprintTitle.hashCode,
      'Sprint Ending Soon',
      '"$sprintTitle" ends in $daysLeft day${daysLeft == 1 ? '' : 's'}',
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }
}
