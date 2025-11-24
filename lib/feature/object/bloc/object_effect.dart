import 'package:freezed_annotation/freezed_annotation.dart';

part 'object_effect.freezed.dart';

@freezed
sealed class ObjectEffect with _$ObjectEffect {
  const factory ObjectEffect.objectCreated({required String apiName}) = ObjectCreatedEffect;
}
