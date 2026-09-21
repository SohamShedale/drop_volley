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
import '../../../../mocks/auth/mock_sign_out_usecase.dart';

void main() {
  late MockSignInUsecase signInUsecase;
  late MockAuthStateChangesUsecase authStateChangesUsecase;
  late MockSignOutUsecase signOutUsecase;
  late MockDeleteAccountUsecase deleteAccountUsecase;

  setUp(() {
    signInUsecase = MockSignInUsecase();
    authStateChangesUsecase = MockAuthStateChangesUsecase();
    signOutUsecase = MockSignOutUsecase();
    deleteAccountUsecase = MockDeleteAccountUsecase();
  });

  group('SignInRequested', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading] when sign in succeeds.',

      build: () {
        when(
          () => signInUsecase(AuthProviderType.google),
        ).thenAnswer((_) async => Success<UserEntity, Failure>(TestData.user));

        return AuthBloc(signInUsecase, authStateChangesUsecase, signOutUsecase, deleteAccountUsecase);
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

        return AuthBloc(signInUsecase, authStateChangesUsecase, signOutUsecase, deleteAccountUsecase);
      },

      act: (bloc) => bloc.add(const SignInRequested(AuthProviderType.google)),

      expect: () => const <AuthState>[AuthLoading(AuthProviderType.google), AuthFailure(AuthenticationFailure())],

      verify: (bloc) {
        verify(() => signInUsecase(AuthProviderType.google)).called(1);
        verifyNoMoreInteractions(signInUsecase);
      },
    );
  });
}
