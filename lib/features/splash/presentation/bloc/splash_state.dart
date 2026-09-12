sealed class SplashState {
  const SplashState();
}

final class SplashInitial extends SplashState {
  const SplashInitial();
}

final class SplashLoading extends SplashState {
  const SplashLoading();
}

final class SplashNavigate extends SplashState {
  // const SplashNavigate(this.destination);

  // final StartupDestination destination;
}

final class SplashComplete extends SplashState {
  const SplashComplete();
}
