class AppConstants {
  // Sobreescribible con --dart-define=API_BASE_URL=http://192.168.x.x:8000
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000',
  );

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);

  // SharedPreferences keys
  static const String kCodUsuario = 'cod_usuario';
  static const String kUsername = 'username';
  static const String kRol = 'rol';

  // Roles
  static const String rolAdmin = 'admin';
  static const String rolCoord = 'coordinador';
  static const String rolStudent = 'estudiante';
}
