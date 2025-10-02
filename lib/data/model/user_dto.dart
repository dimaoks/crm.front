import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    @JsonKey(name: 'idp_id') required String idpId,
    required String name,
    required String email,
    required String language,
    required String? locale,
    @JsonKey(name: 'role_id') required String roleId,
    @JsonKey(name: 'role_name') required String roleName,
    required List<String> roles,
    @JsonKey(name: 'default_service') String? defaultService,
    @JsonKey(name: 'auth_login_as') required bool authLoginAs,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
}
