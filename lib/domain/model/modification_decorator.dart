import 'package:freezed_annotation/freezed_annotation.dart';

part 'modification_decorator.freezed.dart';

@freezed
sealed class ModificationDecorator<T, K, R> with _$ModificationDecorator<T, K, R> {
  const ModificationDecorator._();

  const factory ModificationDecorator.creating({required T value, Map<K, R>? validationErrors}) =
      ModificationDecoratorCreating;

  const factory ModificationDecorator.notEdited({required T value, Map<K, R>? validationErrors}) =
      ModificationDecoratorNotEdited;

  const factory ModificationDecorator.edited({
    required T value,
    required T modifiedValue,
    Map<K, R>? validationErrors,
  }) = ModificationDecoratorEdited;

  @override
  T get value;

  @override
  Map<K, R>? get validationErrors;

  bool get valid => maybeMap(
    orElse: () => false,
    edited: (state) => state.validationErrors?.isEmpty ?? false,
    creating: (value) => value.validationErrors?.isEmpty ?? false,
  );

  bool get isCreating => maybeMap(orElse: () => false, creating: (state) => true);

  R? getError({required K key}) => validationErrors?[key];
}
