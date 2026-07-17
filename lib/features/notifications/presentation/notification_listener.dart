import 'dart:async';

import 'package:bagapp/features/notifications/domain/notification_payload.dart';
import 'package:bagapp/features/notifications/presentation/notification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void handleNotificationRoute(
  GlobalKey<NavigatorState> navigatorKey,
  String? route,
) {
  if (route == null) return;
  unawaited(navigatorKey.currentState?.pushNamed(route));
}

class NotificationSubscriptionListener extends ConsumerStatefulWidget {
  const NotificationSubscriptionListener({
    required this.navigatorKey,
    required this.child,
    super.key,
  });

  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  ConsumerState createState() => _NotificationListenerState();
}

class _NotificationListenerState
    extends ConsumerState<NotificationSubscriptionListener> {
  StreamSubscription<NotificationPayload>? _onForegroundSubscription;
  StreamSubscription<NotificationPayload>? _onBackgroundSubscription;

  @override
  void initState() {
    super.initState();
    final service = ref.read(notificationServiceProvider);
    _onForegroundSubscription = service.onForegroundMessage.listen((payload) {
      debugPrint('📩 Foreground: $payload');
      service.showLocalNotification(payload);
    });

    _onBackgroundSubscription = service.onBackgroundMessage.listen((payload) {
      debugPrint('📱 Abierta desde background: $payload');
    });
  }

  @override
  void dispose() {
    unawaited(_onForegroundSubscription?.cancel());
    unawaited(_onBackgroundSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(fcmTokenProvider, (previous, next) {
      next.whenData((token) => debugPrint('🔑 Token FCM: $token'));
    });
    return widget.child;
  }
}
