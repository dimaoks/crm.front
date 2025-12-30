import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/sort_field.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';

part 'get_territories_config.freezed.dart';

@freezed
abstract class GetTerritoriesConfig with _$GetTerritoriesConfig {
  const factory GetTerritoriesConfig({
    required TerritoryModel territoryModel,
    required TerritoryListItemModel? parent,
    required String? searchText,
    required int page,
    required int limit,
    required SortOrder? sortOrder,
    required SortField? sortField,
  }) = _GetTerritoriesConfig;

  factory GetTerritoriesConfig.firstPage({
    required TerritoryModel territoryModel,
    required TerritoryListItemModel? parent,
    required String? searchText,
    SortOrder? sortOrder,
    SortField? sortField,
  }) => GetTerritoriesConfig(
    territoryModel: territoryModel,
    parent: parent,
    searchText: searchText,
    limit: pageSize,
    page: 1,
    sortOrder: sortOrder,
    sortField: sortField,
  );

  factory GetTerritoriesConfig.nextPage({
    required TerritoryModel territoryModel,
    required TerritoryListItemModel? parent,
    required String? searchText,
    required int page,
    SortOrder? sortOrder,
    SortField? sortField,
  }) => GetTerritoriesConfig(
    territoryModel: territoryModel,
    parent: parent,
    searchText: searchText,
    limit: pageSize,
    page: page,
    sortOrder: sortOrder,
    sortField: sortField,
  );

  static const int pageSize = 10;
}
