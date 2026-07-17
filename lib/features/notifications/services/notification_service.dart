import 'dart:async';

import 'package:bagapp/features/notifications/domain/notification_payload.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

const settings = InitializationSettings(
  android: AndroidInitializationSettings('@mipmap/ic_launcher'),
  iOS: DarwinInitializationSettings(),
);

const androidChannel = AndroidNotificationChannel(
  'high_importance_channel',
  'Notificaciones importantes',
  description: 'Canal usado para notificaciones de pedidos y ofertas',
  importance: Importance.high,
);

class NotificationService {
  const NotificationService(
    this._messaging,
    this._notifications,
  );

  final FirebaseMessaging _messaging;
  final FlutterLocalNotificationsPlugin _notifications;

  Future<String?> initialize() async {
    final settings = await _messaging.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      return null;
    }

    await _initializeLocalNotifications();

    return _messaging.getToken();
  }

  Stream<NotificationPayload> get onForegroundMessage =>
      FirebaseMessaging.onMessage.map(NotificationPayload.fromRemoteMessage);

  Stream<NotificationPayload> get onBackgroundMessage => FirebaseMessaging
      .onMessageOpenedApp
      .map(NotificationPayload.fromRemoteMessage);

  Future<NotificationPayload?> getInitialMessage() async {
    final message = await _messaging.getInitialMessage();
    if (message == null) return null;
    return NotificationPayload.fromRemoteMessage(message);
  }

  Future<void> _initializeLocalNotifications() async {
    await _notifications.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (_) {},
    );
    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);
  }

  void showLocalNotification(NotificationPayload payload) {
    unawaited(
      _notifications.show(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: payload.title,
        body: payload.body,
        notificationDetails: const NotificationDetails(
          iOS: DarwinNotificationDetails(),
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'Notificaciones importantes',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        payload: payload.route,
      ),
    );
  }
}
