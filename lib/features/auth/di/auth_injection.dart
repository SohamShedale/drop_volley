import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource_impl.dart';
import 'package:drop_volley/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:drop_volley/features/auth/data/services/apple_sign_in_service.dart';
import 'package:drop_volley/features/auth/data/services/apple_sign_in_service_impl.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';
import 'package:drop_volley/features/auth/domain/usecases/auth_state_changes_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

void registerAuthDependencies(GetIt getIt) {
  getIt
    // Register sign in related instances
    ..registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance)
    ..registerLazySingleton<FacebookAuth>(() => FacebookAuth.instance)
    ..registerLazySingleton<AppleSignInService>(() => AppleSignInServiceImpl())
    // Register remote datasource
    ..registerLazySingleton<AuthRemoteDatasource>(
      () => AuthRemoteDatasourceImpl(
        getIt<FirebaseAuth>(),
        getIt<GoogleSignIn>(),
        getIt<FacebookAuth>(),
        getIt<AppleSignInService>(),
        getIt<FirebaseFirestore>(),
        getIt<AppLogger>(),
      ),
    )
    // Register repositories
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt()))
    // Register usecases
    ..registerLazySingleton<SignInUsecase>(() => SignInUsecase(getIt()))
    ..registerLazySingleton<SignInWithEmailUsecase>(() => SignInWithEmailUsecase(getIt()))
    ..registerLazySingleton<AuthStateChangesUsecase>(() => AuthStateChangesUsecase(getIt()))
    ..registerLazySingleton<SignOutUsecase>(() => SignOutUsecase(getIt()))
    ..registerLazySingleton<DeleteAccountUsecase>(() => DeleteAccountUsecase(getIt()))
    // Register bloc
    ..registerLazySingleton<AuthBloc>(
      () => AuthBloc(getIt(), getIt(), getIt(), getIt(), getIt())..add(const AuthStarted()),
    );
}
