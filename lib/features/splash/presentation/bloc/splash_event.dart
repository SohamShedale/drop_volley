sealed class SplashEvent {
  const SplashEvent();
}

final class SplashStarted extends SplashEvent {
  const SplashStarted();
}

final class SplashSuccess extends SplashEvent {
  const SplashSuccess();
}
