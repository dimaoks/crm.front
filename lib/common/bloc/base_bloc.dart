// ignore_for_file: avoid_catches_without_on_clauses

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseBloc<E, S> extends Bloc<E, S> {
  BaseBloc(super.initialState);

  FutureOr<void> executeLogic(
    FutureOr<void> Function() logic, {
    FutureOr<void> Function(String? error, dynamic exception, StackTrace stackTrace)? onError,
  }) async {
    try {
      await logic();
    } catch (e, s) {
      await onError?.call('$e, $s', e, s);
    }
  }
}
