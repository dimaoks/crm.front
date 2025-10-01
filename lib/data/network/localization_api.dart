import 'package:dio/dio.dart';

final class LocalizationApi {
  const LocalizationApi({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<Map<String, Map<String, String>>> fetchLocalization() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin-tool/api/translations?domains[]=ADMIN_TOOL&skip_domains=false&skip_entities=true',
    );

    final data = response.data;

    return data?.map((key, value) {
          final map = value is Map<String, dynamic>
              ? value.map((k, v) => MapEntry(k, v is String ? v : ''))
              : <String, String>{};
          return MapEntry(key, map);
        }) ??
        {};
  }
}
