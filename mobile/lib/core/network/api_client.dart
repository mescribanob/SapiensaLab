import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Cliente HTTP centralizado. Añade automáticamente el JWT.
class ApiClient {
  ApiClient._(this.dio, this._storage);

  static const _kTokenKey = 'auth_token';
  final Dio dio;
  final FlutterSecureStorage _storage;

  static Future<ApiClient> create({required String baseUrl}) async {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
        contentType: 'application/json',
        validateStatus: (status) => status != null && status < 500,
      ),
    );
    final storage = const FlutterSecureStorage();
    final client = ApiClient._(dio, storage);

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storage.read(key: _kTokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (e, handler) {
          // Aquí se podría hacer logout si 401, etc.
          handler.next(e);
        },
      ),
    );
    return client;
  }

  Future<void> setToken(String token) => _storage.write(key: _kTokenKey, value: token);
  Future<void> clearToken() => _storage.delete(key: _kTokenKey);
  Future<String?> getToken() => _storage.read(key: _kTokenKey);
}
