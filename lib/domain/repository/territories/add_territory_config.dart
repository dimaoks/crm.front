import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_territory_config.freezed.dart';

@freezed
abstract class AddTerritoryConfig with _$AddTerritoryConfig {
  const factory AddTerritoryConfig({
    required String name,
    required String apiName,
    required DateTime dateFrom,
    required DateTime dateTo,
    required bool isActive,
  }) = _AddTerritoryConfig;
}
