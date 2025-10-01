import 'package:dio/dio.dart';
import 'package:platform_admin/data/model/user_dto.dart';

final class UserApi {
  const UserApi({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<UserDto> getCurrentUser() async {
    final response = await _dio.get<Map<String, dynamic>>('/admin-tool/api/user/current');

    return UserDto.fromJson(response.data as Map<String, dynamic>);
  }
}
