import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationPayload {
  const NotificationPayload({
    required this.title,
    required this.body,
    required this.data,
  });

  factory NotificationPayload.fromRemoteMessage(RemoteMessage message) =>
      NotificationPayload(
        title: message.notification?.title ?? '',
        body: message.notification?.body ?? '',
        data: message.data,
      );

  final String title;
  final String body;
  final Map<String, dynamic>? data;

  String? get route => data?['route'] as String?;

  @override
  String toString() {
    return 'NotificationPayload(title: $title, body: $body, data: $data)';
  }
}
