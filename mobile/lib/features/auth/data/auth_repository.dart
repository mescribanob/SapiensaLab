import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/network/api_client.dart';

class AuthUser {
  final String id;
  final String email;
  final String displayName;
  final String level;
  final int totalPoints;
  final int currentStreak;
  final int bestStreak;

  AuthUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.level,
    required this.totalPoints,
    required this.currentStreak,
    required this.bestStreak,
  });

  factory AuthUser.fromJson(Map<String, dynamic> j) => AuthUser(
        id: j['id'] as String,
        email: j['email'] as String,
        displayName: j['displayName'] as String,
        level: j['level'] as String,
        totalPoints: (j['totalPoints'] as num?)?.toInt() ?? 0,
        currentStreak: (j['currentStreak'] as num?)?.toInt() ?? 0,
        bestStreak: (j['bestStreak'] as num?)?.toInt() ?? 0,
      );
}

class AuthResult {
  final String token;
  final AuthUser user;
  AuthResult(this.token, this.user);
}

class AuthRepository {
  final ApiClient _api;
  AuthRepository(this._api);

  Future<AuthResult> register({
    required String email,
    required String password,
    required String displayName,
    String? level,
  }) async {
    final res = await _api.dio.post(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        'displayName': displayName,
        if (level != null) 'level': level,
      },
    );
    if (res.statusCode != 201) {
      throw _error(res);
    }
    return _parse(res.data['data']);
  }

  Future<AuthResult> login({required String email, required String password}) async {
    final res = await _api.dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    if (res.statusCode != 200) {
      throw _error(res);
    }
    return _parse(res.data['data']);
  }

  Future<AuthResult> _parse(Map<String, dynamic> data) async {
    final token = data['accessToken'] as String;
    final user = AuthUser.fromJson(data['user'] as Map<String, dynamic>);
    await _api.setToken(token);
    return AuthResult(token, user);
  }

  Future<void> logout() => _api.clearToken();

  Exception _error(Response res) {
    final body = res.data;
    final msg = body is Map && body['message'] is String
        ? body['message'] as String
        : 'Algo ha ido mal';
    return Exception(msg);
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(sl<ApiClient>());
});
