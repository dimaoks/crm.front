import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract interface class HasEffects<E> {
  Stream<E> get effects;
}

mixin EffectsMixin<E, S> on BlocBase<S> implements HasEffects<E> {
  final StreamController<E> _effectsController = StreamController<E>.broadcast();

  @override
  Stream<E> get effects => _effectsController.stream;

  @protected
  void addEffect(E effect) => _effectsController.add(effect);

  @mustCallSuper
  @override
  Future<void> close() async {
    await _effectsController.close();
    await super.close();
  }
}
