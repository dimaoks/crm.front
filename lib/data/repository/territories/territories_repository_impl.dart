import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territory_models_config.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';

final class TerritoriesRepositoryImpl implements TerritoriesRepository {
  final List<TerritoryModel> _tempListFull = [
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
    TerritoryModel(
      apiName: 'q2_2025_9',
      name: '2025 Q2',
      dateFrom: DateTime(2025, 4, 1),
      dateTo: DateTime(2025, 7, 30),
      isActive: true,
    ),
    TerritoryModel(
      apiName: 'q3_2025_10',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q2_2025_11',
      name: '2025 Q2',
      dateFrom: DateTime(2025, 4, 1),
      dateTo: DateTime(2025, 7, 30),
      isActive: true,
    ),
    TerritoryModel(
      apiName: 'q3_2025_12',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
  ];

  final List<TerritoryModel> _tempListSearch = [
    TerritoryModel(
      apiName: 'q3_2025_2',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q3_2025_4',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q3_2025_6',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q3_2025_8',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q3_2025_10',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
    TerritoryModel(
      apiName: 'q3_2025_12',
      name: '2025 Q3',
      dateFrom: DateTime(2025, 8, 1),
      dateTo: DateTime(2025, 11, 30),
      isActive: false,
    ),
  ];

  final List<TerritoryModel> _tempListEmpty = [];

  final List<TerritoryListItemModel> _tempTerritoriesList = [
    const TerritoryListItemModel(id: '1', name: 'North Region', hasChild: false),
    const TerritoryListItemModel(id: '2', name: 'South Region', hasChild: false),
    const TerritoryListItemModel(
      id: '3',
      name: 'East Region',
      hasChild: true,
      items: [
        TerritoryListItemModel(
          id: '4',
          name: 'North Region 11111',
          hasChild: true,
          items: [
            TerritoryListItemModel(id: '5', name: 'North Region 9999', hasChild: false),
            TerritoryListItemModel(id: '6', name: 'South Region 8888', hasChild: false),
            TerritoryListItemModel(id: '7', name: 'East Region 7777', hasChild: false),
            TerritoryListItemModel(id: '8', name: 'West Region 6666', hasChild: false),
          ],
        ),
        TerritoryListItemModel(id: '9', name: 'South Region 33333', hasChild: false),
        TerritoryListItemModel(id: '10', name: 'East Region 44444', hasChild: false),
        TerritoryListItemModel(id: '11', name: 'West Region 555555', hasChild: false),
      ],
    ),
    const TerritoryListItemModel(
      id: '12',
      name: 'East Region',
      hasChild: true,
      items: [
        TerritoryListItemModel(
          id: '13',
          name: 'North Region 11111',
          hasChild: true,
          items: [
            TerritoryListItemModel(id: '14', name: 'North Region 9999', hasChild: false),
            TerritoryListItemModel(id: '15', name: 'South Region 8888', hasChild: false),
            TerritoryListItemModel(id: '16', name: 'East Region 7777', hasChild: false),
            TerritoryListItemModel(id: '17', name: 'West Region 6666', hasChild: false),
          ],
        ),
        TerritoryListItemModel(id: '18', name: 'South Region 33333', hasChild: false),
        TerritoryListItemModel(id: '19', name: 'East Region 44444', hasChild: false),
        TerritoryListItemModel(id: '20', name: 'West Region 555555', hasChild: false),
      ],
    ),
    const TerritoryListItemModel(id: '21', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '22', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '23', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '24', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '25', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '26', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '27', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '28', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '29', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '30', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '31', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '32', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '33', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '34', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '35', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '36', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '37', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '38', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(id: '39', name: 'West Region', hasChild: false),
    const TerritoryListItemModel(
      id: '40',
      name: 'East Region',
      hasChild: true,
      items: [
        TerritoryListItemModel(
          id: '41',
          name: 'North Region 11111',
          hasChild: true,
          items: [
            TerritoryListItemModel(id: '42', name: 'North Region 9999', hasChild: false),
            TerritoryListItemModel(id: '43', name: 'South Region 8888', hasChild: false),
            TerritoryListItemModel(id: '44', name: 'East Region 7777', hasChild: false),
            TerritoryListItemModel(id: '45', name: 'West Region 6666', hasChild: false),
          ],
        ),
        TerritoryListItemModel(id: '46', name: 'South Region 33333', hasChild: false),
        TerritoryListItemModel(id: '47', name: 'East Region 44444', hasChild: false),
        TerritoryListItemModel(id: '48', name: 'West Region 555555', hasChild: false),
      ],
    ),
  ];

  @override
  Future<List<TerritoryModel>> getTerritoryModels({required GetTerritoryModelsConfig config}) async {
    // TODO: should be implemented
    await Future.delayed(const Duration(seconds: 1));
    //return Future.value(_tempListEmpty);

    if (config.searchText?.isNotEmpty ?? false) {
      return Future.value(_tempListSearch);
    } else {
      return Future.value(_tempListFull);
    }
  }

  @override
  Future<List<TerritoryListItemModel>> getTerritories({required GetTerritoriesConfig config}) async {
    await Future.delayed(const Duration(seconds: 1));
    return Future.value(_tempTerritoriesList);
  }
}
