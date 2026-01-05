import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';
import 'package:platform_admin/domain/repository/territories/add_territory_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territory_models_config.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/domain/repository/territories/update_territory_config.dart';

final class TerritoriesRepositoryImpl implements TerritoriesRepository {
  final List<TerritoryModel> _tempListFull = [
    TerritoryModel(
      apiName: 'q2_2025_1',
      name: '2025 Q2',
      dateStart: DateTime(2025, 4, 1),
      dateEnd: DateTime(2025, 7, 30),
      status: TerritoryModelStatus.active,
      createdAt: DateTime(2025, 3, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_2',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),

    TerritoryModel(
      apiName: 'q2_2025_3',
      name: '2025 Q2',
      dateStart: DateTime(2025, 4, 1),
      dateEnd: DateTime(2025, 7, 30),
      status: TerritoryModelStatus.active,
      createdAt: DateTime(2025, 3, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_4',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q2_2025_5',
      name: '2025 Q2',
      dateStart: DateTime(2025, 4, 1),
      dateEnd: DateTime(2025, 7, 30),
      status: TerritoryModelStatus.active,
      createdAt: DateTime(2025, 3, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_6',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q2_2025_7',
      name: '2025 Q2',
      dateStart: DateTime(2025, 4, 1),
      dateEnd: DateTime(2025, 7, 30),
      status: TerritoryModelStatus.active,
      createdAt: DateTime(2025, 3, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_8',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q2_2025_9',
      name: '2025 Q2',
      dateStart: DateTime(2025, 4, 1),
      dateEnd: DateTime(2025, 7, 30),
      status: TerritoryModelStatus.active,
      createdAt: DateTime(2025, 3, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_10',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q2_2025_11',
      name: '2025 Q2',
      dateStart: DateTime(2025, 4, 1),
      dateEnd: DateTime(2025, 7, 30),
      status: TerritoryModelStatus.active,
      createdAt: DateTime(2025, 3, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_12',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
  ];

  final List<TerritoryModel> _tempListSearch = [
    TerritoryModel(
      apiName: 'q3_2025_2',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_4',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_6',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_8',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_10',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
    TerritoryModel(
      apiName: 'q3_2025_12',
      name: '2025 Q3',
      dateStart: DateTime(2025, 8, 1),
      dateEnd: DateTime(2025, 11, 30),
      status: TerritoryModelStatus.inactive,
      createdAt: DateTime(2025, 7, 1),
    ),
  ];

  final List<TerritoryListItemModel> _tempTerritoriesList = [
    const TerritoryListItemModel(id: '1', name: 'North Region', hasChild: false),
    const TerritoryListItemModel(id: '2', name: 'South Region', hasChild: false),
    const TerritoryListItemModel(id: '3', name: 'East Region', hasChild: true),
    const TerritoryListItemModel(id: '12', name: 'East Region', hasChild: true),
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
    const TerritoryListItemModel(id: '40', name: 'East Region', hasChild: true),
  ];

  final List<TerritoryListItemModel> _tempTerritoriesSubList = [
    const TerritoryListItemModel(id: '1', name: 'North Region', hasChild: false),
    const TerritoryListItemModel(id: '2', name: 'South Region', hasChild: false),
    const TerritoryListItemModel(id: '3', name: 'East Region', hasChild: true),
    const TerritoryListItemModel(id: '9', name: 'South Region 33333', hasChild: false),
    const TerritoryListItemModel(id: '10', name: 'East Region 44444', hasChild: false),
    const TerritoryListItemModel(id: '11', name: 'West Region 555555', hasChild: false),
  ];

  @override
  Future<List<TerritoryModel>> getTerritoryModels({required GetTerritoryModelsConfig config}) async {
    // TODO: should be implemented
    await Future.delayed(const Duration(seconds: 1));
    // return Future.value([]);
    if (config.searchText?.isNotEmpty ?? false) {
      return Future.value(_tempListSearch);
    } else {
      return Future.value(_tempListFull);
    }
  }

  @override
  Future<List<TerritoryListItemModel>> getTerritories({required GetTerritoriesConfig config}) async {
    await Future.delayed(const Duration(seconds: 1));
    // return Future.value([]);
    final result = (config.parent == null)
        ? _tempTerritoriesList.sublist(0, GetTerritoriesConfig.pageSize)
        : _tempTerritoriesSubList;
    return result.map((e) => e.copyWith(parent: config.parent)).toList();
  }

  @override
  Future<bool> addTerritoryModel({required AddTerritoryConfig config}) async {
    await Future.delayed(const Duration(seconds: 1));
    // return TerritoryModel(
    //   apiName: 'test_territory',
    //   name: 'Test Territory',
    //   dateStart: DateTime(2025, 1, 1),
    //   dateEnd: DateTime(2025, 12, 31),
    //   status: TerritoryModelStatus.active,
    //   createdAt: DateTime(2025, 1, 1),
    // );
    return true;
  }

  @override
  Future<bool> updateTerritoryModel({required UpdateTerritoryConfig config}) async {
    await Future.delayed(const Duration(seconds: 1));
    // return TerritoryModel(
    //   apiName: 'test_territory',
    //   name: 'Test Territory',
    //   dateStart: DateTime(2025, 1, 1),
    //   dateEnd: DateTime(2025, 12, 31),
    //   status: TerritoryModelStatus.active,
    //   createdAt: DateTime(2025, 1, 1),
    // );
    return true;
  }
}
