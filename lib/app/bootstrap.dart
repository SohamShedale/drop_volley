import 'package:drop_volley/app/app.dart';
import 'package:drop_volley/app/config/app_initializer.dart';
import 'package:drop_volley/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await AppInitializer.initialize();

  runApp(const App());
}
