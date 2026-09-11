import 'dart:async';

import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/usecases/auth_state_changes_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._signInUsecase, this._authStateChangesUsecase, this._signOutUsecase) : super(const AuthInitial()) {
    on<AuthStarted>(_onAuthStarted);
    on<AuthUserChanged>(_onAuthUserChanged);
    on<SignInRequested>(_onSignInRequested);
    on<SignOutRequested>(_onSignOutRequested);
  }

  final SignInUsecase _signInUsecase;
  final AuthStateChangesUsecase _authStateChangesUsecase;
  final SignOutUsecase _signOutUsecase;

  StreamSubscription<UserEntity?>? _subscription;

  Future<void> _onAuthStarted(AuthStarted event, Emitter<AuthState> emit) async {
    await _subscription?.cancel();

    _subscription = _authStateChangesUsecase().listen((user) {
      add(AuthUserChanged(user));
    });
  }

  void _onAuthUserChanged(AuthUserChanged event, Emitter<AuthState> emit) {
    if (event.user == null) {
      emit(const AuthUnauthenticated());
    } else {
      emit(AuthAuthenticated(event.user!));
    }
  }

  Future<void> _onSignInRequested(SignInRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading(event.provider));

    final result = await _signInUsecase(event.provider);

    switch (result) {
      case Success():
        break;
      case FailureResult(:final failure):
        emit(AuthFailure(failure));
    }
  }

  Future<void> _onSignOutRequested(SignOutRequested event, Emitter<AuthState> emit) async {
    await _signOutUsecase();
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
