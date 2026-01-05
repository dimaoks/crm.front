import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';

part 'update_territory_config.freezed.dart';

@freezed
abstract class UpdateTerritoryConfig with _$UpdateTerritoryConfig {
  const factory UpdateTerritoryConfig({
    required String apiName,
    String? name,
    DateTime? dateFrom,
    DateTime? dateTo,
    TerritoryModelStatus? status,
  }) = _UpdateTerritoryConfig;
}
