import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories_repository.dart';

final class TerritoriesRepositoryImpl implements TerritoriesRepository {
  @override
  Future<List<TerritoryModel>> getTerritories() async {
    // TODO: should be implemented
    await Future.delayed(const Duration(seconds: 1));
    return Future.value([]);
  }
}
