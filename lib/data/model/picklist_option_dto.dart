import 'package:freezed_annotation/freezed_annotation.dart';

part 'picklist_option_dto.freezed.dart';
part 'picklist_option_dto.g.dart';

@freezed
abstract class PicklistOptionDto with _$PicklistOptionDto {
  const factory PicklistOptionDto({
    required String label,
    @JsonKey(name: 'api_name') required String apiName,
    @JsonKey(name: 'is_default') required bool isDefault,
  }) = _PicklistOptionDto;

  factory PicklistOptionDto.fromJson(Map<String, dynamic> json) => _$PicklistOptionDtoFromJson(json);
}
