import 'package:dio/dio.dart';
import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/data/model/permission_set_dto.dart';

final class MetadataApi {
  const MetadataApi({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<List<ObjectMetadataDto>> getObjects() async {
    final response = await _dio.get<Map<String, dynamic>>('/schema/objects');

    final dtos = response.data?['data'] as List<dynamic>;

    return dtos.cast<Map<String, dynamic>>().map(ObjectMetadataDto.fromJson).toList();
  }

  Future<ObjectMetadataDto> getObjectByApiName(String objectApiName) async {
    final response = await _dio.get<Map<String, dynamic>>('/schema/objects/$objectApiName?withoutSystemFields=true');

    return ObjectMetadataDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<PermissionSetDto>> getPermissionSets() async {
    final response = await _dio.get<Map<String, dynamic>>('/schema/permissionsets');

    final dtos = response.data?['data'] as List<dynamic>;

    return dtos.cast<Map<String, dynamic>>().map(PermissionSetDto.fromJson).toList();
  }

  Future<bool> deleteField({required String objectApiName, required String fieldApiName}) async {
    final response = await _dio.delete<Map<String, dynamic>>('/schema/$objectApiName/fields/$fieldApiName');
    return response.data?['message'] == 'success';
  }

  Future<bool> deployMetadataComponents({required String label, required List<Map<String, dynamic>> components}) async {
    final data = {'label': label, 'async': false, 'components': components};

    final response = await _dio.post<Map<String, dynamic>>('/schema/deployments', data: data);

    return response.data?['status'] == 'Completed';
  }
}
