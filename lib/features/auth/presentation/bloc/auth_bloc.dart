import 'dart:async';

import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/usecases/auth_state_changes_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(
    this._signInUsecase,
    this._signInWithEmailUsecase,
    this._authStateChangesUsecase,
    this._signOutUsecase,
    this._deleteAccountUsecase,
  ) : super(const AuthInitial()) {
    on<AuthStarted>(_onAuthStarted);
    on<AuthUserChanged>(_onAuthUserChanged);
    on<SignInRequested>(_onSignInRequested);
    on<SignInWithEmailRequested>(_onSignInWithEmailRequested);
    on<SignOutRequested>(_onSignOutRequested);
    on<DeleteAccountRequested>(_onDeleteAccountRequested);
  }

  final SignInUsecase _signInUsecase;
  final SignInWithEmailUsecase _signInWithEmailUsecase;
  final AuthStateChangesUsecase _authStateChangesUsecase;
  final SignOutUsecase _signOutUsecase;
  final DeleteAccountUsecase _deleteAccountUsecase;

  StreamSubscription<UserEntity?>? _subscription;
  bool _isDeletingAccount = false;
  bool _accountDeleted = false;

  Future<void> _onAuthStarted(AuthStarted event, Emitter<AuthState> emit) async {
    await _subscription?.cancel();

    _subscription = _authStateChangesUsecase().listen((user) {
      add(AuthUserChanged(user));
    });
  }

  void _onAuthUserChanged(AuthUserChanged event, Emitter<AuthState> emit) {
    if (_isDeletingAccount) return;
    if (_accountDeleted && event.user == null) return;

    if (event.user == null) {
      emit(const AuthUnauthenticated());
    } else {
      _accountDeleted = false;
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
        if (failure is AccountLinkRequiredFailure) {
          emit(AuthLinkRequired(attemptedProvider: event.provider, email: failure.email));
        } else {
          emit(AuthFailure(failure));
        }
    }
  }

  Future<void> _onSignInWithEmailRequested(SignInWithEmailRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading(AuthProviderType.email));

    final result = await _signInWithEmailUsecase(email: event.email, password: event.password);

    switch (result) {
      case Success():
        break;
      case FailureResult(:final failure):
        emit(AuthFailure(failure));
    }
  }

  Future<void> _onSignOutRequested(SignOutRequested event, Emitter<AuthState> emit) async {
    emit(const AuthSigningOut());

    final result = await _signOutUsecase();

    switch (result) {
      case Success():
        emit(const AuthUnauthenticated());
      case FailureResult(:final failure):
        emit(AuthFailure(failure));
    }
  }

  Future<void> _onDeleteAccountRequested(DeleteAccountRequested event, Emitter<AuthState> emit) async {
    if (_isDeletingAccount) return;
    _isDeletingAccount = true;

    final currentUser = state is AuthAuthenticated ? (state as AuthAuthenticated).user : null;

    emit(const AuthDeletingAccount());

    final result = await _deleteAccountUsecase(provider: event.provider, password: event.password);

    switch (result) {
      case Success():
        _isDeletingAccount = false;
        _accountDeleted = true;
        emit(const AuthAccountDeleted());
      case FailureResult(:final failure):
        _isDeletingAccount = false;
        if (failure is UserCancelledFailure) {
          if (currentUser != null) {
            emit(AuthAuthenticated(currentUser));
          } else {
            emit(const AuthInitial());
          }
        } else {
          emit(AuthFailure(failure));
          if (currentUser != null) {
            emit(AuthAuthenticated(currentUser));
          }
        }
    }
  }

  List<AuthProviderType> getLinkedProviders() => _deleteAccountUsecase.getLinkedProviders();

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
