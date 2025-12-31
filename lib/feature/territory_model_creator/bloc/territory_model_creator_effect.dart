import 'package:freezed_annotation/freezed_annotation.dart';

part 'territory_model_creator_effect.freezed.dart';

@freezed
sealed class TerritoryModelCreatorEffect with _$TerritoryModelCreatorEffect {
  const factory TerritoryModelCreatorEffect.showSuccess(String message) = ShowSuccessEffect;

  const factory TerritoryModelCreatorEffect.showError(String message) = ShowErrorEffect;
}