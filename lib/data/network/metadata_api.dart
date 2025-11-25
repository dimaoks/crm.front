import 'package:dio/dio.dart';
import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/data/model/permission_set_dto.dart';
import 'package:platform_admin/domain/model/deploy_action.dart';

final class MetadataApi {
  const MetadataApi({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<List<ObjectMetadataDto>> getObjects() async {
    final response = await _dio.get<Map<String, dynamic>>('/platform/api/v1/schema/objects');

    final dtos = response.data?['data'] as List<dynamic>;

    return dtos.cast<Map<String, dynamic>>().map(ObjectMetadataDto.fromJson).toList();
  }

  Future<ObjectMetadataDto> getObjectByApiName(String objectApiName) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/platform/api/v1/schema/objects/$objectApiName?skipSystemFields=true',
    );

    return ObjectMetadataDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<PermissionSetDto>> getPermissionSets() async {
    final response = await _dio.get<Map<String, dynamic>>('/platform/api/v1/schema/permissionsets');

    final dtos = response.data?['data'] as List<dynamic>?;

    return dtos?.cast<Map<String, dynamic>>().map(PermissionSetDto.fromJson).toList() ?? [];
  }

  Future<bool> deleteField({required String objectApiName, required String fieldApiName}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/platform/api/v1/schema/deployments',
      data: {
        'label': 'Delete field $fieldApiName from $objectApiName',
        'async': false,
        'components': [
          {
            'definition': {'targetObjectApiName': objectApiName, 'apiName': fieldApiName},
            'type': 'CustomField',
            'action': DeployAction.delete.key,
          },
        ],
      },
    );

    return response.data?['status'] == 'Completed';
  }

  Future<bool> deployMetadataComponents({required String label, required List<Map<String, dynamic>> components}) async {
    final data = {'label': label, 'async': false, 'components': components};

    final response = await _dio.post<Map<String, dynamic>>('/platform/api/v1/schema/deployments', data: data);

    return response.data?['status'] == 'Completed';
  }
}
