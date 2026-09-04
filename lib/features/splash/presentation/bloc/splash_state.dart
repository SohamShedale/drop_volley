import 'package:drop_volley/core/constants/app_enums.dart';

sealed class SplashState {}

final class SplashInitial extends SplashState {}

final class SplashLoading extends SplashState {}

final class SplashNavigate extends SplashState {
  SplashNavigate(this.destination);

  final StartupDestination destination;
}
