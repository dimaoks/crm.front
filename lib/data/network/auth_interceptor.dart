import 'package:dio/dio.dart';

import '../storage/local_storage_service.dart';
import '../storage/storage_keys.dart';

final class AuthInterceptor extends Interceptor {
  final LocalStorageService _localStorageService;

  AuthInterceptor(this._localStorageService);

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _localStorageService.getString(StorageKeys.authToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }
}
