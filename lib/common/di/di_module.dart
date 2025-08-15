abstract class DiModule {
  const DiModule();

  T get<T extends Object>();

  void registerScope();

  void unregisterScope();
}
