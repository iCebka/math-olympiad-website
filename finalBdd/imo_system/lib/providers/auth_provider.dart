import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api_service.dart';
import '../core/constants.dart';
import '../models/entities.dart';
import '../services/auth_service.dart';

enum AuthStatus { uninitialized, authenticating, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();
  AuthStatus status = AuthStatus.uninitialized;
  Usuario? user;
  String? errorMessage;

  Future<void> bootstrap() async {
    final prefs = await SharedPreferences.getInstance();
    final cod = prefs.getString(AppConstants.kCodUsuario);
    if (cod == null) {
      status = AuthStatus.unauthenticated;
    } else {
      user = Usuario(
        codUsuario: cod,
        username: prefs.getString(AppConstants.kUsername) ?? '',
        rol: prefs.getString(AppConstants.kRol) ?? 'estudiante',
      );
      status = AuthStatus.authenticated;
    }
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    status = AuthStatus.authenticating;
    errorMessage = null;
    notifyListeners();
    try {
      user = await _service.login(username, password);
      status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e is ApiException ? e.message : e.toString();
      status = AuthStatus.unauthenticated;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _service.logout();
    user = null;
    status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}
