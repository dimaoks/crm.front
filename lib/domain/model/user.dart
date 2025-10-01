import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/user_dto.dart';
import 'package:platform_admin/domain/model/language.dart';

part 'user.freezed.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String idpId,
    required String name,
    required String email,
    required Language language,
    required String locale,
    required String roleId,
    required String roleName,
    required List<String> roles,
    required bool authLoginAs,
    String? defaultService,
  }) = _User;

  factory User.fromDto(UserDto dto) => User(
    id: dto.id,
    idpId: dto.idpId,
    name: dto.name,
    email: dto.email,
    language: Language.from(dto.language),
    locale: dto.locale,
    roleId: dto.roleId,
    roleName: dto.roleName,
    roles: dto.roles,
    authLoginAs: dto.authLoginAs,
    defaultService: dto.defaultService,
  );
}
