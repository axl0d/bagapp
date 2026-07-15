import 'dart:async';
import 'dart:developer';

import 'package:bagapp/features/notifications/domain/notification_payload.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };
  await Firebase.initializeApp();

  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    final notification = NotificationPayload.fromRemoteMessage(initialMessage);
    debugPrint('🚀 App abierta desde terminated con: $notification');
  }

  runApp(await builder());
}
