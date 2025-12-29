import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

EventTransformer<E> debounceIf<E>(bool Function(E event) predicate, Duration duration) => (events, mapper) {
  final debounced = events.where(predicate).debounceTime(duration);
  final passthrough = events.where((e) => !predicate(e));
  return MergeStream([debounced, passthrough]).asyncExpand(mapper);
};
