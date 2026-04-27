import 'auditoria.dart';

enum UserRole { admin, user }

UserRole _roleFromString(String? s) {
  switch (s?.toUpperCase()) {
    case 'ADMIN':
      return UserRole.admin;
    default:
      return UserRole.user;
  }
}

class Usuario extends Auditoria {
  final int codUsuario;
  final String username;
  final UserRole rol;

  const Usuario({
    required this.codUsuario,
    required this.username,
    required this.rol,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  bool get isAdmin => rol == UserRole.admin;

  factory Usuario.fromJson(Map<String, dynamic> j) => Usuario(
        codUsuario: j['cod_usuario'] as int,
        username: j['username'] as String,
        rol: _roleFromString(j['rol'] as String?),
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_usuario': codUsuario,
        'username': username,
        'rol': rol.name.toUpperCase(),
        ...Auditoria.toJsonAudit(this),
      };
}
