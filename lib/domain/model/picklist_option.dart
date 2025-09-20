import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/picklist_option_dto.dart';

part 'picklist_option.freezed.dart';

@freezed
abstract class PicklistOption with _$PicklistOption {
  const factory PicklistOption({required String name, required String apiValue, required bool isDefault}) =
      _PicklistOption;

  factory PicklistOption.fromDto(PicklistOptionDto dto) =>
      PicklistOption(name: dto.label, apiValue: dto.apiName, isDefault: dto.isDefault);
}
