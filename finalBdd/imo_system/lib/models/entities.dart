// Modelos 1:1 con la API FastAPI/MySQL.
// Todos los IDs son String (VARCHAR) excepto cod_premio (int).

T? _s<T>(dynamic v) => v as T?;

class Usuario {
  final String codUsuario;
  final String username;
  final String rol;
  final String? estado;

  Usuario({
    required this.codUsuario,
    required this.username,
    required this.rol,
    this.estado,
  });

  bool get isAdmin => rol == 'admin';
  bool get isCoord => rol == 'coordinador';

  factory Usuario.fromJson(Map<String, dynamic> j) => Usuario(
        codUsuario: j['cod_usuario'].toString(),
        username: j['username'].toString(),
        rol: j['rol'].toString(),
        estado: _s<String>(j['estado']),
      );
}

class Pais {
  final String codPais;
  final String? nombrePais;
  final String? idioma;
  final String? continente;
  final String? contactoPais;
  final String? userCodUsuario;

  Pais({
    required this.codPais,
    this.nombrePais,
    this.idioma,
    this.continente,
    this.contactoPais,
    this.userCodUsuario,
  });

  factory Pais.fromJson(Map<String, dynamic> j) => Pais(
        codPais: j['cod_pais'].toString(),
        nombrePais: _s<String>(j['nombre_pais']),
        idioma: _s<String>(j['idioma']),
        continente: _s<String>(j['continente']),
        contactoPais: _s<String>(j['contacto_pais']),
        userCodUsuario: _s<String>(j['user_cod_usuario']),
      );
}

class Ciudad {
  final String codCiudad;
  final String? nombreCiudad;
  final String paisCodPais;

  Ciudad({required this.codCiudad, this.nombreCiudad, required this.paisCodPais});

  factory Ciudad.fromJson(Map<String, dynamic> j) => Ciudad(
        codCiudad: j['cod_ciudad'].toString(),
        nombreCiudad: _s<String>(j['nombre_ciudad']),
        paisCodPais: j['pais_cod_pais'].toString(),
      );
}

class Escuela {
  final String codEscuela;
  final String? nombreEscuela;
  final String? contactoEscuela;
  final String ciudadCodCiudad;

  Escuela({
    required this.codEscuela,
    this.nombreEscuela,
    this.contactoEscuela,
    required this.ciudadCodCiudad,
  });

  factory Escuela.fromJson(Map<String, dynamic> j) => Escuela(
        codEscuela: j['cod_escuela'].toString(),
        nombreEscuela: _s<String>(j['nombre_escuela']),
        contactoEscuela: _s<String>(j['contacto_escuela']),
        ciudadCodCiudad: j['ciudad_cod_ciudad'].toString(),
      );
}

class Edicion {
  final String codEdicion;
  final int? anio;
  final String? fechaInicio;
  final String? fechaFin;
  final String? contactoEdicion;
  final String paisCodAnfitrion;
  final String ciudadCodAnfitrion;

  Edicion({
    required this.codEdicion,
    this.anio,
    this.fechaInicio,
    this.fechaFin,
    this.contactoEdicion,
    required this.paisCodAnfitrion,
    required this.ciudadCodAnfitrion,
  });

  factory Edicion.fromJson(Map<String, dynamic> j) => Edicion(
        codEdicion: j['cod_edicion'].toString(),
        anio: j['anio'] is int ? j['anio'] as int : int.tryParse('${j['anio']}'),
        fechaInicio: _s<String>(j['fecha_inicio']?.toString()),
        fechaFin: _s<String>(j['fecha_fin']?.toString()),
        contactoEdicion: _s<String>(j['contacto_edicion']),
        paisCodAnfitrion: j['pais_cod_anfitrion'].toString(),
        ciudadCodAnfitrion: j['ciudad_cod_anfitrion'].toString(),
      );
}

class Tema {
  final String idTema;
  final String? nombreTema;
  Tema({required this.idTema, this.nombreTema});
  factory Tema.fromJson(Map<String, dynamic> j) =>
      Tema(idTema: j['id_tema'].toString(), nombreTema: _s<String>(j['nombre_tema']));
}

class Premio {
  final int codPremio;
  final String? nombrePremio;
  final String? descripcion;
  Premio({required this.codPremio, this.nombrePremio, this.descripcion});
  factory Premio.fromJson(Map<String, dynamic> j) => Premio(
        codPremio: j['cod_premio'] is int
            ? j['cod_premio'] as int
            : int.parse(j['cod_premio'].toString()),
        nombrePremio: _s<String>(j['nombre_premio']),
        descripcion: _s<String>(j['descripcion']),
      );
}

class Tutor {
  final String codTutor;
  final String? nombreTutor;
  final String? apellidoTutor;
  final String paisCodPais;
  Tutor({
    required this.codTutor,
    this.nombreTutor,
    this.apellidoTutor,
    required this.paisCodPais,
  });
  factory Tutor.fromJson(Map<String, dynamic> j) => Tutor(
        codTutor: j['cod_tutor'].toString(),
        nombreTutor: _s<String>(j['nombre_tutor']),
        apellidoTutor: _s<String>(j['apellido_tutor']),
        paisCodPais: j['pais_cod_pais'].toString(),
      );
  String get fullName => '${nombreTutor ?? ''} ${apellidoTutor ?? ''}'.trim();
}

class JefeDelegacion {
  final String codJefe;
  final String? nombreJefe;
  final String? apellidoJefe;
  final String paisCodPais;
  JefeDelegacion({
    required this.codJefe,
    this.nombreJefe,
    this.apellidoJefe,
    required this.paisCodPais,
  });
  factory JefeDelegacion.fromJson(Map<String, dynamic> j) => JefeDelegacion(
        codJefe: j['cod_jefe'].toString(),
        nombreJefe: _s<String>(j['nombre_jefe']),
        apellidoJefe: _s<String>(j['apellido_jefe']),
        paisCodPais: j['pais_cod_pais'].toString(),
      );
  String get fullName => '${nombreJefe ?? ''} ${apellidoJefe ?? ''}'.trim();
}

class Participante {
  final String codParticipante;
  final String? nombre;
  final String? apellido;
  final String paisCodPais;
  final String escuelaCodEscuela;
  Participante({
    required this.codParticipante,
    this.nombre,
    this.apellido,
    required this.paisCodPais,
    required this.escuelaCodEscuela,
  });
  factory Participante.fromJson(Map<String, dynamic> j) => Participante(
        codParticipante: j['cod_participante'].toString(),
        nombre: _s<String>(j['nombre_participante']),
        apellido: _s<String>(j['apellido_participante']),
        paisCodPais: j['pais_cod_pais'].toString(),
        escuelaCodEscuela: j['escuela_cod_escuela'].toString(),
      );
  String get fullName => '${nombre ?? ''} ${apellido ?? ''}'.trim();
}

class Problema {
  final String codProblema;
  final String? enunciado;
  final int? numProblema;
  final int? dia;
  final String tutorCodAutor;
  final String edicionCodEdicion;
  final String temaIdTema;
  Problema({
    required this.codProblema,
    this.enunciado,
    this.numProblema,
    this.dia,
    required this.tutorCodAutor,
    required this.edicionCodEdicion,
    required this.temaIdTema,
  });
  factory Problema.fromJson(Map<String, dynamic> j) => Problema(
        codProblema: j['cod_problema'].toString(),
        enunciado: _s<String>(j['enunciado']),
        numProblema: j['num_problema'] is int ? j['num_problema'] as int : int.tryParse('${j['num_problema']}'),
        dia: j['dia'] is int ? j['dia'] as int : int.tryParse('${j['dia']}'),
        tutorCodAutor: j['tutor_cod_autor'].toString(),
        edicionCodEdicion: j['edicion_cod_edicion'].toString(),
        temaIdTema: j['tema_id_tema'].toString(),
      );
}

class Solucion {
  final String codSolucion;
  final String? solucion;
  final String tutorCodTutor;
  final String problemaCodProblema;
  Solucion({
    required this.codSolucion,
    this.solucion,
    required this.tutorCodTutor,
    required this.problemaCodProblema,
  });
  factory Solucion.fromJson(Map<String, dynamic> j) => Solucion(
        codSolucion: j['cod_solucion'].toString(),
        solucion: _s<String>(j['solucion']),
        tutorCodTutor: j['tutor_cod_tutor'].toString(),
        problemaCodProblema: j['problema_cod_problema'].toString(),
      );
}

class Delegacion {
  final String paisCodPais;
  final String edicionCodEdicion;
  final String tutorCodTutor;
  final String jefeCodJefe;
  Delegacion({
    required this.paisCodPais,
    required this.edicionCodEdicion,
    required this.tutorCodTutor,
    required this.jefeCodJefe,
  });
  factory Delegacion.fromJson(Map<String, dynamic> j) => Delegacion(
        paisCodPais: j['pais_cod_pais'].toString(),
        edicionCodEdicion: j['edicion_cod_edicion'].toString(),
        tutorCodTutor: j['tutor_cod_tutor'].toString(),
        jefeCodJefe: j['jefeDelegacion_cod_jefe'].toString(),
      );
}

class Participacion {
  final String codParticipante;
  final String paisCodPais;
  final String edicionCodEdicion;
  final String? fechaRegistro;
  final String? statusRegistro;
  final int premioCodPremio;
  Participacion({
    required this.codParticipante,
    required this.paisCodPais,
    required this.edicionCodEdicion,
    this.fechaRegistro,
    this.statusRegistro,
    required this.premioCodPremio,
  });
  factory Participacion.fromJson(Map<String, dynamic> j) => Participacion(
        codParticipante: j['participante_cod_participante'].toString(),
        paisCodPais: j['delegacion_pais_cod_pais'].toString(),
        edicionCodEdicion: j['delegacion_edicion_cod_edicion'].toString(),
        fechaRegistro: _s<String>(j['fecha_registro']?.toString()),
        statusRegistro: _s<String>(j['status_registro']),
        premioCodPremio: j['premio_cod_premio'] is int
            ? j['premio_cod_premio'] as int
            : int.parse(j['premio_cod_premio'].toString()),
      );
}

class Puntaje {
  final String codParticipante;
  final String paisCodPais;
  final String edicionCodEdicion;
  final String codProblema;
  final double puntaje;
  final String tutorCodRevisor;
  Puntaje({
    required this.codParticipante,
    required this.paisCodPais,
    required this.edicionCodEdicion,
    required this.codProblema,
    required this.puntaje,
    required this.tutorCodRevisor,
  });
  factory Puntaje.fromJson(Map<String, dynamic> j) => Puntaje(
        codParticipante: j['participacion_participante_cod_participante'].toString(),
        paisCodPais: j['participacion_delegacion_pais_cod_pais'].toString(),
        edicionCodEdicion: j['participacion_delegacion_edicion_cod_edicion'].toString(),
        codProblema: j['problema_cod_problema'].toString(),
        puntaje: (j['puntaje'] as num?)?.toDouble() ?? 0.0,
        tutorCodRevisor: j['tutor_cod_revisor'].toString(),
      );
}
