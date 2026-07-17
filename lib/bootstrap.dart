import 'dart:async';
import 'dart:developer';

import 'package:bagapp/features/notifications/presentation/notification_listener.dart';
import 'package:bagapp/features/notifications/presentation/notification_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };
  await Firebase.initializeApp();

  final container = ProviderContainer();
  final initialMessage = await container
      .read(notificationServiceProvider)
      .getInitialMessage();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: await builder(),
    ),
  );

  if (initialMessage != null) {
    handleNotificationRoute(rootNavigatorKey, initialMessage.route);
  }
}
