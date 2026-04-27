import '../core/api_service.dart';
import '../models/entities.dart';

class AuthService {
  final _api = ApiService.instance;

  /// La API hace SHA-256 del lado server: enviamos password en claro.
  Future<Usuario> login(String username, String password) async {
    final data = await _api.post('/login', body: {
      'username': username,
      'password': password,
    }) as Map<String, dynamic>;

    final user = Usuario(
      codUsuario: data['cod_usuario'].toString(),
      username: data['username'].toString(),
      rol: data['rol'].toString(),
      estado: 'activo',
    );

    await _api.setSession(
      codUsuario: user.codUsuario,
      username: user.username,
      rol: user.rol,
    );
    return user;
  }

  Future<void> logout() => _api.clearSession();
}
