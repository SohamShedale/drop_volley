import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_state_changes_usecase.dart';
import '../../../../mocks/auth/mock_delete_account_usecase.dart';
import '../../../../mocks/auth/mock_sign_in_usecase.dart';
import '../../../../mocks/auth/mock_sign_in_with_email_usecase.dart';
import '../../../../mocks/auth/mock_sign_out_usecase.dart';

void main() {
  late MockSignInUsecase signInUsecase;
  late MockSignInWithEmailUsecase signInWithEmailUsecase;
  late MockAuthStateChangesUsecase authStateChangesUsecase;
  late MockSignOutUsecase signOutUsecase;
  late MockDeleteAccountUsecase deleteAccountUsecase;

  setUp(() {
    signInUsecase = MockSignInUsecase();
    signInWithEmailUsecase = MockSignInWithEmailUsecase();
    authStateChangesUsecase = MockAuthStateChangesUsecase();
    signOutUsecase = MockSignOutUsecase();
    deleteAccountUsecase = MockDeleteAccountUsecase();
  });

  AuthBloc createBloc() {
    return AuthBloc(
      signInUsecase,
      signInWithEmailUsecase,
      authStateChangesUsecase,
      signOutUsecase,
      deleteAccountUsecase,
    );
  }

  group('SignInRequested', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading] when sign in succeeds.',

      build: () {
        when(
          () => signInUsecase(AuthProviderType.google),
        ).thenAnswer((_) async => Success<UserEntity, Failure>(TestData.user));

        return createBloc();
      },

      act: (bloc) => bloc.add(const SignInRequested(AuthProviderType.google)),

      expect: () => const <AuthState>[AuthLoading(AuthProviderType.google)],

      verify: (_) {
        verify(() => signInUsecase(AuthProviderType.google)).called(1);
        verifyNoMoreInteractions(signInUsecase);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthFailure] when sign in fails.',

      build: () {
        when(
          () => signInUsecase(AuthProviderType.google),
        ).thenAnswer((_) async => Result<UserEntity, Failure>.failure(const AuthenticationFailure()));

        return createBloc();
      },

      act: (bloc) => bloc.add(const SignInRequested(AuthProviderType.google)),

      expect: () => const <AuthState>[AuthLoading(AuthProviderType.google), AuthFailure(AuthenticationFailure())],

      verify: (bloc) {
        verify(() => signInUsecase(AuthProviderType.google)).called(1);
        verifyNoMoreInteractions(signInUsecase);
      },
    );
  });

  group('SignInWithEmailRequested', () {
    const testEmail = 'reviewer@dropvolley.com';
    const testPassword = 'Password123!';

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading] when email sign in succeeds.',
      build: () {
        when(
          () => signInWithEmailUsecase(email: testEmail, password: testPassword),
        ).thenAnswer((_) async => Success<UserEntity, Failure>(TestData.user));

        return createBloc();
      },
      act: (bloc) => bloc.add(const SignInWithEmailRequested(email: testEmail, password: testPassword)),
      expect: () => const <AuthState>[AuthLoading(AuthProviderType.email)],
      verify: (_) {
        verify(() => signInWithEmailUsecase(email: testEmail, password: testPassword)).called(1);
        verifyNoMoreInteractions(signInWithEmailUsecase);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthFailure] when email sign in fails.',
      build: () {
        when(
          () => signInWithEmailUsecase(email: testEmail, password: testPassword),
        ).thenAnswer((_) async => const FailureResult<UserEntity, Failure>(InvalidCredentialFailure()));

        return createBloc();
      },
      act: (bloc) => bloc.add(const SignInWithEmailRequested(email: testEmail, password: testPassword)),
      expect: () => const <AuthState>[AuthLoading(AuthProviderType.email), AuthFailure(InvalidCredentialFailure())],
      verify: (_) {
        verify(() => signInWithEmailUsecase(email: testEmail, password: testPassword)).called(1);
        verifyNoMoreInteractions(signInWithEmailUsecase);
      },
    );
  });

  group('AuthUserChanged', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthAuthenticated] when user is not null.',
      build: () {
        return createBloc();
      },

      act: (bloc) => bloc.add(AuthUserChanged(TestData.user)),

      expect: () => <AuthState>[AuthAuthenticated(TestData.user)],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthUnauthenticated] when user is null',

      build: () {
        return createBloc();
      },

      act: (bloc) => bloc.add(AuthUserChanged(null)),

      expect: () => const <AuthState>[AuthUnauthenticated()],
    );
  });

  group('SignOutRequested', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthSigningOut, AuthUnauthenticated] when sign out succeeds.',

      build: () {
        when(() => signOutUsecase()).thenAnswer((_) async => const Result<void, Failure>.success(null));

        return createBloc();
      },

      act: (bloc) => bloc.add(const SignOutRequested()),

      expect: () => const <AuthState>[AuthSigningOut(), AuthUnauthenticated()],

      verify: (_) {
        verify(() => signOutUsecase()).called(1);
        verifyNoMoreInteractions(signOutUsecase);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthSigningOut, AuthFailure] when sign out fails.',

      build: () {
        when(() => signOutUsecase()).thenAnswer((_) async => const Result<void, Failure>.failure(ServerFailure()));

        return createBloc();
      },

      act: (bloc) => bloc.add(const SignOutRequested()),

      expect: () => const <AuthState>[AuthSigningOut(), AuthFailure(ServerFailure())],

      verify: (_) {
        verify(() => signOutUsecase()).called(1);
        verifyNoMoreInteractions(signOutUsecase);
      },
    );
  });

  group('DeleteAccountRequested', () {
    late Completer<Result<void, Failure>> completer;

    blocTest<AuthBloc, AuthState>(
      'does not emit authentication states while deleting account.',

      build: () {
        completer = Completer();

        when(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) => completer.future);

        return createBloc();
      },

      act: (bloc) async {
        bloc.add(const DeleteAccountRequested());

        await Future<void>.delayed(Duration.zero);

        bloc.add(AuthUserChanged(TestData.user));

        completer.complete(const Success<void, Failure>(null));
      },

      expect: () => const <AuthState>[AuthDeletingAccount(), AuthAccountDeleted()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthAccountDeleted] when delete account succeeds.',

      build: () {
        when(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => const Result<void, Failure>.success(null));

        return createBloc();
      },

      act: (bloc) => bloc.add(const DeleteAccountRequested()),

      expect: () => const <AuthState>[AuthDeletingAccount(), AuthAccountDeleted()],

      verify: (_) {
        verify(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).called(1);
        verifyNoMoreInteractions(deleteAccountUsecase);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'ignores a late unauthenticated auth event after successful account deletion',
      build: () {
        when(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => const Result<void, Failure>.success(null));
        return createBloc();
      },
      act: (bloc) async {
        bloc.add(const DeleteAccountRequested());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const AuthUserChanged(null));
      },
      expect: () => const <AuthState>[AuthDeletingAccount(), AuthAccountDeleted()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthFailure] when delete account fails.',

      build: () {
        when(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => const Result<void, Failure>.failure(AuthenticationFailure()));

        return createBloc();
      },

      act: (bloc) => bloc.add(const DeleteAccountRequested()),

      expect: () => const <AuthState>[AuthDeletingAccount(), AuthFailure(AuthenticationFailure())],

      verify: (_) {
        verify(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).called(1);
        verifyNoMoreInteractions(deleteAccountUsecase);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'suppresses error and does not emit AuthFailure when user cancels reauthentication',
      build: () {
        when(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => const Result<void, Failure>.failure(UserCancelledFailure()));

        return createBloc();
      },
      act: (bloc) => bloc.add(const DeleteAccountRequested()),
      expect: () => const <AuthState>[AuthDeletingAccount(), AuthInitial()],
      verify: (_) {
        verify(
          () => deleteAccountUsecase(
            provider: any(named: 'provider'),
            password: any(named: 'password'),
          ),
        ).called(1);
        verifyNoMoreInteractions(deleteAccountUsecase);
      },
    );
  });
}
