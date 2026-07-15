import 'package:bagapp/features/notifications/services/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseMessagingProvider = Provider<FirebaseMessaging>(
  (_) => FirebaseMessaging.instance,
);

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final messaging = ref.watch(firebaseMessagingProvider);
  return NotificationService(messaging);
});

final fcmTokenProvider = FutureProvider<String?>((ref) {
  final service = ref.watch(notificationServiceProvider);
  return service.initialize();
});
