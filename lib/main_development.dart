import 'package:bagapp/app/app.dart';
import 'package:bagapp/bootstrap.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  await bootstrap(() => const ProviderScope(child: App()));
}
