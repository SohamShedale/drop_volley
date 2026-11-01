import 'dart:async';

import 'package:drop_volley/app/app.dart';
import 'package:drop_volley/app/config/app_initializer.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource.dart';
import 'package:drop_volley/firebase/firebase_options_dev.dart' as dev_firebase;
import 'package:drop_volley/firebase/firebase_options_prod.dart' as prod_firebase;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final flavor = appFlavor;

  final firebaseOptions = switch (flavor) {
    'dev' => dev_firebase.DefaultFirebaseOptions.currentPlatform,
    'prod' => prod_firebase.DefaultFirebaseOptions.currentPlatform,
    _ => throw StateError('Unknown app flavor: $flavor. Use --flavor dev or --flavor prod.'),
  };

  await Firebase.initializeApp(options: firebaseOptions);

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stackTrace) {
    unawaited(FirebaseCrashlytics.instance.recordError(error, stackTrace, fatal: true));
    return true;
  };

  await AppInitializer.initialize();

  await getIt<MatchesLocalDatasource>().removeExpiredFixtures();

  await getIt<RemoteConfigService>().initialize();

  runApp(const App());
}
