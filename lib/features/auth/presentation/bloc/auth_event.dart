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

final class SignOutRequested extends AuthEvent {
  const SignOutRequested();
}

final class DeleteAccountRequested extends AuthEvent {
  const DeleteAccountRequested();
}
