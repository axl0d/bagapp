import 'package:bagapp/features/notifications/domain/notification_payload.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  const NotificationService(this._messaging);

  final FirebaseMessaging _messaging;

  Future<String?> initialize() async {
    final settings = await _messaging.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      return null;
    }
    return _messaging.getToken();
  }

  Stream<NotificationPayload> get onForegroundMessage =>
      FirebaseMessaging.onMessage.map(NotificationPayload.fromRemoteMessage);

  Stream<NotificationPayload> get onBackgroundMessage => FirebaseMessaging
      .onMessageOpenedApp
      .map(NotificationPayload.fromRemoteMessage);
}
