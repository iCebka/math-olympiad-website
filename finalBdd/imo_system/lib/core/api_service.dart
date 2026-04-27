import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'constants.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;
  ApiException(this.message, {this.statusCode, this.data});

  @override
  String toString() => 'ApiException($statusCode): $message';
}

/// Singleton Dio. La API usa `cod_usuario` (no JWT) para validar permisos.
/// Inyectamos automáticamente `user_cod_usuario` como query param en
/// PUT/DELETE/GET protegidos cuando hay sesión activa.
class ApiService {
  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.apiBaseUrl,
        connectTimeout: AppConstants.connectTimeout,
        receiveTimeout: AppConstants.receiveTimeout,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
  }

  static final ApiService instance = ApiService._internal();
  late final Dio _dio;
  Dio get dio => _dio;

  String? _codUsuarioCache;

  Future<String?> get codUsuario async {
    if (_codUsuarioCache != null) return _codUsuarioCache;
    final prefs = await SharedPreferences.getInstance();
    _codUsuarioCache = prefs.getString(AppConstants.kCodUsuario);
    return _codUsuarioCache;
  }

  Future<void> setSession({
    required String codUsuario,
    required String username,
    required String rol,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.kCodUsuario, codUsuario);
    await prefs.setString(AppConstants.kUsername, username);
    await prefs.setString(AppConstants.kRol, rol);
    _codUsuarioCache = codUsuario;
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.kCodUsuario);
    await prefs.remove(AppConstants.kUsername);
    await prefs.remove(AppConstants.kRol);
    _codUsuarioCache = null;
  }

  // -------- Verbos genéricos --------

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) =>
      _safe(() => _dio.get(path, queryParameters: query));

  Future<dynamic> post(String path, {dynamic body, Map<String, dynamic>? query}) =>
      _safe(() => _dio.post(path, data: body, queryParameters: query));

  Future<dynamic> put(String path, {dynamic body, Map<String, dynamic>? query}) =>
      _safe(() => _dio.put(path, data: body, queryParameters: query));

  Future<dynamic> delete(String path, {Map<String, dynamic>? query}) =>
      _safe(() => _dio.delete(path, queryParameters: query));

  Future<dynamic> _safe(Future<Response> Function() req) async {
    try {
      final r = await req();
      return r.data;
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      final data = e.response?.data;
      String msg;
      if (data is Map && data['detail'] != null) {
        msg = data['detail'].toString();
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        msg = 'Tiempo de espera agotado.';
      } else if (e.type == DioExceptionType.connectionError) {
        msg = 'No se pudo conectar al servidor (${AppConstants.apiBaseUrl}).';
      } else {
        msg = e.message ?? 'Error desconocido';
      }
      throw ApiException(msg, statusCode: code, data: data);
    }
  }
}
