import 'package:flutter/material.dart';

import 'package:hawalayk/app.dart';
import 'package:hawalayk/core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies(); // GetIt
  runApp(const HawalaykApp());
}
