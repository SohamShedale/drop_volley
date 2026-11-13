part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading(this.provider);

  final AuthProviderType provider;

  @override
  List<Object> get props => [provider];
}

final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);

  final UserEntity user;

  @override
  List<Object> get props => [user];
}

final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

final class AuthAccountDeleted extends AuthState {
  const AuthAccountDeleted();
}

final class AuthDeletingAccount extends AuthState {
  const AuthDeletingAccount();
}

final class AuthSigningOut extends AuthState {
  const AuthSigningOut();
}

final class AuthFailure extends AuthState {
  const AuthFailure(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class AuthLinkRequired extends AuthState {
  const AuthLinkRequired({required this.attemptedProvider, this.email});

  final AuthProviderType attemptedProvider;
  final String? email;

  @override
  List<Object> get props => [attemptedProvider, ?email];
}
