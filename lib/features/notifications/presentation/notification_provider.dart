import 'package:bagapp/features/notifications/services/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseMessagingProvider = Provider<FirebaseMessaging>(
  (_) => FirebaseMessaging.instance,
);

final localNotificationProvider = Provider<FlutterLocalNotificationsPlugin>(
  (_) => FlutterLocalNotificationsPlugin(),
);

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final messaging = ref.watch(firebaseMessagingProvider);
  final localNotification = ref.watch(localNotificationProvider);
  return NotificationService(messaging, localNotification);
});

final fcmTokenProvider = FutureProvider<String?>((ref) {
  final service = ref.watch(notificationServiceProvider);
  return service.initialize();
});
