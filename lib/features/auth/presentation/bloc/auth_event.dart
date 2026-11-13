part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

/// Start listening to [Firebase] auth changes.
final class AuthStarted extends AuthEvent {
  const AuthStarted();
}

final class AuthUserChanged extends AuthEvent {
  const AuthUserChanged(this.user);

  final UserEntity? user;

  @override
  List<Object> get props => [?user];
}

final class SignInRequested extends AuthEvent {
  const SignInRequested(this.provider);

  final AuthProviderType provider;

  @override
  List<Object> get props => [provider];
}

final class SignInWithEmailRequested extends AuthEvent {
  const SignInWithEmailRequested({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object> get props => [email, password];
}

final class SignOutRequested extends AuthEvent {
  const SignOutRequested();
}

final class DeleteAccountRequested extends AuthEvent {
  const DeleteAccountRequested({this.provider, this.password});

  final AuthProviderType? provider;
  final String? password;

  @override
  List<Object> get props => [?provider, ?password];
}
