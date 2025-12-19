import 'package:freezed_annotation/freezed_annotation.dart';

part 'territory_model.freezed.dart';

@freezed
abstract class TerritoryModel with _$TerritoryModel {
  const factory TerritoryModel({required String name}) = _TerritoryModel;
}
