import 'package:drop_volley/app/app.dart';
import 'package:drop_volley/app/config/app_initializer.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppInitializer.initialize();

  runApp(const App());
}
