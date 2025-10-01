import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:platform_admin/data/network/auth_interceptor.dart';
import 'package:platform_admin/data/network/localization_api.dart';
import 'package:platform_admin/data/network/metadata_api.dart';
import 'package:platform_admin/data/network/user_api.dart';
import 'package:platform_admin/data/storage/local_storage_service.dart';
import 'package:web/web.dart' hide Response;

final class NetworkClient {
  const NetworkClient._({required this.dio});

  final Dio dio;

  MetadataApi get metadataApi => MetadataApi(dio: dio);

  LocalizationApi get localizationApi => LocalizationApi(dio: dio);

  UserApi get userApi => UserApi(dio: dio);

  static NetworkClient setup(LocalStorageService localStorageService) {
    final Uri currentUri = Uri.parse(window.location.href);
    final Uri uri = Uri(
      scheme: kDebugMode ? 'https' : currentUri.scheme,
      host: kDebugMode ? 'dev-1750057548-tt.pharmahrm.com' : currentUri.host,
    );

    final dio = Dio(
      BaseOptions(
        baseUrl: uri.toString(),
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.addAll([AuthInterceptor(localStorageService)]);

    return NetworkClient._(dio: dio);
  }
}
