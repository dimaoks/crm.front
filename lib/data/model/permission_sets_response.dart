import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/permission_set_dto.dart';

part 'permission_sets_response.freezed.dart';
part 'permission_sets_response.g.dart';

@freezed
abstract class PermissionSetsResponse with _$PermissionSetsResponse {
  const factory PermissionSetsResponse({required List<PermissionSetDto> data}) = _PermissionSetsResponse;

  factory PermissionSetsResponse.fromJson(Map<String, dynamic> json) => _$PermissionSetsResponseFromJson(json);
}
