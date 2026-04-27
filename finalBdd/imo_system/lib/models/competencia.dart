import 'auditoria.dart';

class Edicion extends Auditoria {
  final int codEdicion;
  final int anio;
  final String sede;
  final DateTime? fechaInicio;
  final DateTime? fechaFin;

  const Edicion({
    required this.codEdicion,
    required this.anio,
    required this.sede,
    this.fechaInicio,
    this.fechaFin,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Edicion.fromJson(Map<String, dynamic> j) => Edicion(
        codEdicion: j['cod_edicion'] as int,
        anio: j['anio'] as int,
        sede: j['sede'] as String,
        fechaInicio: Auditoria.parseDate(j['fecha_inicio']),
        fechaFin: Auditoria.parseDate(j['fecha_fin']),
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_edicion': codEdicion,
        'anio': anio,
        'sede': sede,
        if (fechaInicio != null) 'fecha_inicio': fechaInicio!.toIso8601String(),
        if (fechaFin != null) 'fecha_fin': fechaFin!.toIso8601String(),
        ...Auditoria.toJsonAudit(this),
      };
}

class Problema extends Auditoria {
  final int codProblema;
  final int codEdicion;
  final int idTema;       // 1: Algebra, 2: Combinatoria, 3: Geometría, 4: Teoría Números
  final int dia;          // 1 ó 2
  final int numProblema;  // 1..3 por día
  final String enunciado;

  const Problema({
    required this.codProblema,
    required this.codEdicion,
    required this.idTema,
    required this.dia,
    required this.numProblema,
    required this.enunciado,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Problema.fromJson(Map<String, dynamic> j) => Problema(
        codProblema: j['cod_problema'] as int,
        codEdicion: j['cod_edicion'] as int,
        idTema: j['id_tema'] as int,
        dia: j['dia'] as int,
        numProblema: j['num_problema'] as int,
        enunciado: (j['enunciado'] ?? '') as String,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_problema': codProblema,
        'cod_edicion': codEdicion,
        'id_tema': idTema,
        'dia': dia,
        'num_problema': numProblema,
        'enunciado': enunciado,
        ...Auditoria.toJsonAudit(this),
      };
}

class Puntaje extends Auditoria {
  final int codPuntaje;
  final int codParticipante;
  final int codProblema;
  final int? codTutorRevisor;
  final int valor; // 0..7 — validado en UI

  const Puntaje({
    required this.codPuntaje,
    required this.codParticipante,
    required this.codProblema,
    required this.valor,
    this.codTutorRevisor,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  })  : assert(valor >= 0 && valor <= 7, 'El puntaje debe estar entre 0 y 7');

  factory Puntaje.fromJson(Map<String, dynamic> j) => Puntaje(
        codPuntaje: j['cod_puntaje'] as int,
        codParticipante: j['cod_participante'] as int,
        codProblema: j['cod_problema'] as int,
        valor: j['valor'] as int,
        codTutorRevisor: j['cod_tutor_revisor'] as int?,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_puntaje': codPuntaje,
        'cod_participante': codParticipante,
        'cod_problema': codProblema,
        'valor': valor,
        if (codTutorRevisor != null) 'cod_tutor_revisor': codTutorRevisor,
        ...Auditoria.toJsonAudit(this),
      };
}

class Premio extends Auditoria {
  final int codPremio;
  final int codParticipante;
  final int codEdicion;
  final String tipo; // ORO, PLATA, BRONCE, MENCION

  const Premio({
    required this.codPremio,
    required this.codParticipante,
    required this.codEdicion,
    required this.tipo,
    super.fechaCreacion,
    super.fechaModificacion,
    super.codUsuarioCreador,
    super.codUsuarioModificador,
    super.estado,
  });

  factory Premio.fromJson(Map<String, dynamic> j) => Premio(
        codPremio: j['cod_premio'] as int,
        codParticipante: j['cod_participante'] as int,
        codEdicion: j['cod_edicion'] as int,
        tipo: j['tipo'] as String,
        fechaCreacion: Auditoria.parseDate(j['fecha_creacion']),
        fechaModificacion: Auditoria.parseDate(j['fecha_modificacion']),
        codUsuarioCreador: j['cod_usuario_creador'] as int?,
        codUsuarioModificador: j['cod_usuario_modificador'] as int?,
        estado: j['estado'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cod_premio': codPremio,
        'cod_participante': codParticipante,
        'cod_edicion': codEdicion,
        'tipo': tipo,
        ...Auditoria.toJsonAudit(this),
      };
}
