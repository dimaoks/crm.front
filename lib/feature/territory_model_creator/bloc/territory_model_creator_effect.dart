import 'package:freezed_annotation/freezed_annotation.dart';

part 'territory_model_creator_effect.freezed.dart';

@freezed
sealed class TerritoryModelCreatorEffect with _$TerritoryModelCreatorEffect {
  const factory TerritoryModelCreatorEffect.modelCreated() = ModelCreatedEffect;

  const factory TerritoryModelCreatorEffect.modelUpdated() = ModelUpdatedEffect;
}
