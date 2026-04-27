/// Mixin de campos de auditoría compartidos por todas las entidades del DER.
class Auditoria {
  final DateTime? fechaCreacion;
  final DateTime? fechaModificacion;
  final int? codUsuarioCreador;
  final int? codUsuarioModificador;
  final String? estado;

  const Auditoria({
    this.fechaCreacion,
    this.fechaModificacion,
    this.codUsuarioCreador,
    this.codUsuarioModificador,
    this.estado,
  });

  static DateTime? parseDate(dynamic v) =>
      v == null ? null : DateTime.tryParse(v.toString());

  static Map<String, dynamic> toJsonAudit(Auditoria a) => {
        if (a.fechaCreacion != null) 'fecha_creacion': a.fechaCreacion!.toIso8601String(),
        if (a.fechaModificacion != null) 'fecha_modificacion': a.fechaModificacion!.toIso8601String(),
        if (a.codUsuarioCreador != null) 'cod_usuario_creador': a.codUsuarioCreador,
        if (a.codUsuarioModificador != null) 'cod_usuario_modificador': a.codUsuarioModificador,
        if (a.estado != null) 'estado': a.estado,
      };
}
