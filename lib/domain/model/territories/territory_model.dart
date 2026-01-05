import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';

part 'territory_model.freezed.dart';

@freezed
abstract class TerritoryModel with _$TerritoryModel {
  const factory TerritoryModel({
    required String apiName,
    required String name,
    required DateTime dateStart,
    required DateTime dateEnd,
    required DateTime createdAt,
    required TerritoryModelStatus status,
  }) = _TerritoryModel;
}
