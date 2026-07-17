import 'package:bagapp/bootstrap.dart';
import 'package:bagapp/features/notifications/presentation/notification_listener.dart';
import 'package:bagapp/features/splash/presentation/splash_screen.dart';
import 'package:bagapp/l10n/l10n.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return NotificationSubscriptionListener(
      navigatorKey: rootNavigatorKey,
      child: MaterialApp(
        navigatorKey: rootNavigatorKey,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SplashScreen(),
      ),
    );
  }
}
