import 'package:platform_admin/domain/model/territories/territory_model.dart';

abstract class TerritoriesRepository {
  Future<List<TerritoryModel>> getTerritories();
}
