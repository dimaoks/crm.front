import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories_repository.dart';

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

  @override
  Future<List<TerritoryModel>> getTerritories() async {
    // TODO: should be implemented
    await Future.delayed(const Duration(seconds: 1));
    return Future.value(_tempList);
  }
}
