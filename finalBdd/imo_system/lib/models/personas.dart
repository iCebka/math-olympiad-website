import 'auditoria.dart';

class Participante extends Auditoria {
  final int codParticipante;
  final String nombre;
  final String apellido;
  final DateTime? fechaNacimiento;
  final int? codEscuela;
  final int? codPais;

  const Participante({
    required this.codParticipante,
    required this.nombre,
    required this.apellido,
    this.fechaNacimiento,
    this.codEscuela,
    this.codPais,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  String get nombreCompleto => '$nombre $apellido';

  factory Participante.fromJson(Map<String, dynamic> j) => Participante(
        codParticipante: j['cod_participante'] as int,
        nombre: j['nombre'] as String,
        apellido: j['apellido'] as String,
        fechaNacimiento: Auditoria.parseDate(j['fecha_nacimiento']),
        codEscuela: j['cod_escuela'] as int?,
        codPais: j['cod_pais'] as int?,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_participante': codParticipante,
        'nombre': nombre,
        'apellido': apellido,
        if (fechaNacimiento != null)
          'fecha_nacimiento': fechaNacimiento!.toIso8601String(),
        if (codEscuela != null) 'cod_escuela': codEscuela,
        if (codPais != null) 'cod_pais': codPais,
        ...Auditoria.toJsonAudit(this),
      };
}

class Tutor extends Auditoria {
  final int codTutor;
  final String nombre;
  final String apellido;
  final String? email;

  const Tutor({
    required this.codTutor,
    required this.nombre,
    required this.apellido,
    this.email,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Tutor.fromJson(Map<String, dynamic> j) => Tutor(
        codTutor: j['cod_tutor'] as int,
        nombre: j['nombre'] as String,
        apellido: j['apellido'] as String,
        email: j['email'] as String?,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_tutor': codTutor,
        'nombre': nombre,
        'apellido': apellido,
        if (email != null) 'email': email,
        ...Auditoria.toJsonAudit(this),
      };
}

class JefeDelegacion extends Auditoria {
  final int codJefe;
  final String nombre;
  final String apellido;
  final int? codPais;

  const JefeDelegacion({
    required this.codJefe,
    required this.nombre,
    required this.apellido,
    this.codPais,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory JefeDelegacion.fromJson(Map<String, dynamic> j) => JefeDelegacion(
        codJefe: j['cod_jefe'] as int,
        nombre: j['nombre'] as String,
        apellido: j['apellido'] as String,
        codPais: j['cod_pais'] as int?,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_jefe': codJefe,
        'nombre': nombre,
        'apellido': apellido,
        if (codPais != null) 'cod_pais': codPais,
        ...Auditoria.toJsonAudit(this),
      };
}
