import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territory_models_config.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';

final class TerritoriesRepositoryImpl implements TerritoriesRepository {
  final List<TerritoryModel> _tempList = [
    TerritoryModel(
      apiName: 'q2_2025_1',
      name: '2025 Q2',
      dateFrom: DateTime(2025, 4, 1),
      dateTo: DateTime(2025, 7, 30),
      isActive: true,
    ),
    TerritoryModel(
      apiName: 'q3_2025_2',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),

    TerritoryModel(
      apiName: 'q2_2025_3',
      name: '2025 Q2',
      dateFrom: DateTime(2025, 4, 1),
      dateTo: DateTime(2025, 7, 30),
      isActive: true,
    ),
    TerritoryModel(
      apiName: 'q3_2025_4',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q2_2025_5',
      name: '2025 Q2',
      dateFrom: DateTime(2025, 4, 1),
      dateTo: DateTime(2025, 7, 30),
      isActive: true,
    ),
    TerritoryModel(
      apiName: 'q3_2025_6',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q2_2025_7',
      name: '2025 Q2',
      dateFrom: DateTime(2025, 4, 1),
      dateTo: DateTime(2025, 7, 30),
      isActive: true,
    ),
    TerritoryModel(
      apiName: 'q3_2025_8',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
  ];

  final List<TerritoryListItemModel> _tempTerritoriesList = [
    const TerritoryListItemModel(id: '1', name: 'North Region'),
    const TerritoryListItemModel(id: '2', name: 'South Region'),
    const TerritoryListItemModel(
      id: '3',
      name: 'East Region',
      items: [
        TerritoryListItemModel(
          id: '111111',
          name: 'North Region 11111',
          items: [
            TerritoryListItemModel(id: '9999', name: 'North Region 9999'),
            TerritoryListItemModel(id: '8888', name: 'South Region 8888'),
            TerritoryListItemModel(id: '7777', name: 'East Region 7777'),
            TerritoryListItemModel(id: '6666', name: 'West Region 6666'),
          ],
        ),
        TerritoryListItemModel(id: '222222', name: 'South Region 33333'),
        TerritoryListItemModel(id: '333333', name: 'East Region 44444'),
        TerritoryListItemModel(id: '444444', name: 'West Region 555555'),
      ],
    ),
    const TerritoryListItemModel(id: '4', name: 'West Region'),
  ];

  @override
  Future<List<TerritoryModel>> getTerritoryModels({required GetTerritoryModelsConfig config}) async {
    // TODO: should be implemented
    await Future.delayed(const Duration(seconds: 3));
    return Future.value(_tempList);
  }

  @override
  Future<List<TerritoryListItemModel>> getTerritories({required GetTerritoriesConfig config}) async {
    await Future.delayed(const Duration(seconds: 3));
    return Future.value(_tempTerritoriesList);
  }
}
