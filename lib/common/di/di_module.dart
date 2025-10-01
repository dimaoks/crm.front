import 'dart:async';

abstract class DiModule {
  const DiModule();

  T get<T extends Object>();

  FutureOr<void> registerScope();

  FutureOr<void> unregisterScope();
}
