import '../core/api_service.dart';

/// Wrappers de las vistas SQL expuestas en /reportes/*.
class ReportesService {
  final _api = ApiService.instance;

  Future<List<Map<String, dynamic>>> _list(String path) async {
    final data = await _api.get(path) as List;
    return data.cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> participantesEdicion([String? codEdicion]) =>
      _list(codEdicion == null
          ? '/reportes/participantes-edicion'
          : '/reportes/participantes-edicion/$codEdicion');

  Future<List<Map<String, dynamic>>> puntajesParticipantes([String? codEdicion]) =>
      _list(codEdicion == null
          ? '/reportes/puntajes-participantes'
          : '/reportes/puntajes-participantes/edicion/$codEdicion');

  Future<List<Map<String, dynamic>>> ranking([String? codEdicion]) =>
      _list(codEdicion == null
          ? '/reportes/ranking-edicion'
          : '/reportes/ranking-edicion/$codEdicion');

  Future<List<Map<String, dynamic>>> problemas([String? codEdicion]) =>
      _list(codEdicion == null
          ? '/reportes/problemas'
          : '/reportes/problemas/$codEdicion');

  Future<List<Map<String, dynamic>>> problemasTemaEdicion([String? codEdicion]) =>
      problemas(codEdicion);

  Future<List<Map<String, dynamic>>> delegacionesPais([String? codEdicion]) =>
      _list(codEdicion == null
          ? '/reportes/delegaciones-pais'
          : '/reportes/delegaciones-pais/$codEdicion');

  Future<List<Map<String, dynamic>>> soluciones([String? codProblema]) =>
      _list(codProblema == null
          ? '/reportes/soluciones'
          : '/reportes/soluciones/$codProblema');

  Future<List<Map<String, dynamic>>> premiosEdicion([String? codEdicion]) =>
      _list(codEdicion == null
          ? '/reportes/premios-edicion'
          : '/reportes/premios-edicion/$codEdicion');
}
