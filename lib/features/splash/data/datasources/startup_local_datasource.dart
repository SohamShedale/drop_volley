final class StartupLocalDatasource {
  const StartupLocalDatasource();

  Future<void> initialize() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
  }
}
