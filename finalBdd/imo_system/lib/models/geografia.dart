import 'auditoria.dart';

class Pais extends Auditoria {
  final int codPais;
  final String nombrePais;
  final String? continente;

  const Pais({
    required this.codPais,
    required this.nombrePais,
    this.continente,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Pais.fromJson(Map<String, dynamic> j) => Pais(
        codPais: j['cod_pais'] as int,
        nombrePais: j['nombre_pais'] as String,
        continente: j['continente'] as String?,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_pais': codPais,
        'nombre_pais': nombrePais,
        if (continente != null) 'continente': continente,
        ...Auditoria.toJsonAudit(this),
      };
}

class Ciudad extends Auditoria {
  final int codCiudad;
  final int codPais;
  final String nombreCiudad;

  const Ciudad({
    required this.codCiudad,
    required this.codPais,
    required this.nombreCiudad,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Ciudad.fromJson(Map<String, dynamic> j) => Ciudad(
        codCiudad: j['cod_ciudad'] as int,
        codPais: j['cod_pais'] as int,
        nombreCiudad: j['nombre_ciudad'] as String,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_ciudad': codCiudad,
        'cod_pais': codPais,
        'nombre_ciudad': nombreCiudad,
        ...Auditoria.toJsonAudit(this),
      };
}

class Escuela extends Auditoria {
  final int codEscuela;
  final int codCiudad;
  final String nombreEscuela;

  const Escuela({
    required this.codEscuela,
    required this.codCiudad,
    required this.nombreEscuela,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Escuela.fromJson(Map<String, dynamic> j) => Escuela(
        codEscuela: j['cod_escuela'] as int,
        codCiudad: j['cod_ciudad'] as int,
        nombreEscuela: j['nombre_escuela'] as String,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_escuela': codEscuela,
        'cod_ciudad': codCiudad,
        'nombre_escuela': nombreEscuela,
        ...Auditoria.toJsonAudit(this),
      };
}
