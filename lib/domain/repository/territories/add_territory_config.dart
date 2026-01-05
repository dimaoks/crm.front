import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';

part 'add_territory_config.freezed.dart';

@freezed
abstract class AddTerritoryConfig with _$AddTerritoryConfig {
  const factory AddTerritoryConfig({
    required String name,
    required String apiName,
    required DateTime dateFrom,
    required DateTime dateTo,
    required TerritoryModelStatus status,
  }) = _AddTerritoryConfig;
}
