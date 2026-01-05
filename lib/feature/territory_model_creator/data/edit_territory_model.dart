import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';

part 'edit_territory_model.freezed.dart';

@freezed
abstract class EditTerritoryModel with _$EditTerritoryModel {
  const factory EditTerritoryModel({
    required String apiName,
    required String name,
    required TerritoryModelStatus status,
    DateTime? dateStart,
    DateTime? dateEnd,
  }) = _EditTerritoryModel;

  factory EditTerritoryModel.empty() =>
      const EditTerritoryModel(name: '', apiName: '', status: TerritoryModelStatus.inactive);

  factory EditTerritoryModel.fromModel(TerritoryModel model) => EditTerritoryModel(
    apiName: model.apiName,
    name: model.name,
    dateStart: model.dateStart,
    dateEnd: model.dateEnd,
    status: model.status,
  );
}
