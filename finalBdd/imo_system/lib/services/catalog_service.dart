import '../core/api_service.dart';
import '../models/entities.dart';

/// Servicios para los CRUDs principales. Cada método inyecta `user_cod_usuario`
/// como query string en PUT/DELETE (la API lo exige para validar rol).
class CatalogService {
  final _api = ApiService.instance;

  Future<String> _uid() async {
    final id = await _api.codUsuario;
    if (id == null) throw Exception('Sesión no iniciada');
    return id;
  }

  // -------- PAÍSES --------
  Future<List<Pais>> listPaises() async {
    final data = await _api.get('/paises') as List;
    return data.map((e) => Pais.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createPais(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/paises', body: {...body, 'user_cod_usuario': uid});
  }

  Future<void> updatePais(String codPais, Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.put('/paises/$codPais', body: body, query: {'user_cod_usuario': uid});
  }

  Future<void> deletePais(String codPais) async {
    final uid = await _uid();
    await _api.delete('/paises/$codPais', query: {'user_cod_usuario': uid});
  }

  // -------- CIUDADES --------
  Future<List<Ciudad>> listCiudades() async {
    final data = await _api.get('/ciudades') as List;
    return data.map((e) => Ciudad.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createCiudad(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/ciudades', body: {...body, 'user_cod_usuario': uid});
  }

  Future<void> deleteCiudad(String cod) async {
    final uid = await _uid();
    await _api.delete('/ciudades/$cod', query: {'user_cod_usuario': uid});
  }

  // -------- EDICIONES --------
  Future<List<Edicion>> listEdiciones() async {
    final data = await _api.get('/ediciones') as List;
    return data.map((e) => Edicion.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createEdicion(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/ediciones', body: {...body, 'user_cod_usuario': uid});
  }

  Future<void> updateEdicion(String cod, Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.put('/ediciones/$cod', body: body, query: {'user_cod_usuario': uid});
  }

  Future<void> deleteEdicion(String cod) async {
    final uid = await _uid();
    await _api.delete('/ediciones/$cod', query: {'user_cod_usuario': uid});
  }

  // -------- ESCUELAS --------
  Future<List<Escuela>> listEscuelas() async {
    final data = await _api.get('/escuelas') as List;
    return data.map((e) => Escuela.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createEscuela(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/escuelas', body: {...body, 'user_cod_usuario': uid});
  }

  // -------- TEMAS --------
  Future<List<Tema>> listTemas() async {
    final data = await _api.get('/temas') as List;
    return data.map((e) => Tema.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createTema(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/temas', body: {...body, 'user_cod_usuario': uid});
  }

  // -------- PREMIOS --------
  Future<List<Premio>> listPremios() async {
    final data = await _api.get('/premios') as List;
    return data.map((e) => Premio.fromJson(e as Map<String, dynamic>)).toList();
  }

  // -------- TUTORES / JEFES --------
  Future<List<Tutor>> listTutores() async {
    final data = await _api.get('/tutores') as List;
    return data.map((e) => Tutor.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<JefeDelegacion>> listJefes() async {
    final data = await _api.get('/jefes-delegacion') as List;
    return data.map((e) => JefeDelegacion.fromJson(e as Map<String, dynamic>)).toList();
  }

  // -------- PARTICIPANTES --------
  Future<List<Participante>> listParticipantes() async {
    final data = await _api.get('/participantes') as List;
    return data.map((e) => Participante.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createParticipante(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/participantes', body: {...body, 'user_cod_usuario': uid});
  }

  Future<void> deleteParticipante(String cod) async {
    final uid = await _uid();
    await _api.delete('/participantes/$cod', query: {'user_cod_usuario': uid});
  }

  // -------- PROBLEMAS / SOLUCIONES --------
  Future<List<Problema>> listProblemas() async {
    final data = await _api.get('/problemas') as List;
    return data.map((e) => Problema.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Solucion>> listSoluciones() async {
    final data = await _api.get('/soluciones') as List;
    return data.map((e) => Solucion.fromJson(e as Map<String, dynamic>)).toList();
  }

  // -------- DELEGACIONES / PARTICIPACIONES --------
  Future<List<Delegacion>> listDelegaciones() async {
    final data = await _api.get('/delegaciones') as List;
    return data.map((e) => Delegacion.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Participacion>> listParticipaciones() async {
    final data = await _api.get('/participaciones') as List;
    return data.map((e) => Participacion.fromJson(e as Map<String, dynamic>)).toList();
  }

  // -------- PUNTAJES --------
  Future<List<Puntaje>> listPuntajes() async {
    final data = await _api.get('/puntajes') as List;
    return data.map((e) => Puntaje.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createPuntaje(Map<String, dynamic> body) async {
    final uid = await _uid();
    await _api.post('/puntajes', body: {...body, 'user_cod_usuario': uid});
  }

  Future<void> updatePuntaje({
    required String codParticipante,
    required String codPais,
    required String codEdicion,
    required String codProblema,
    required Map<String, dynamic> body,
  }) async {
    final uid = await _uid();
    await _api.put(
      '/puntajes/$codParticipante/$codPais/$codEdicion/$codProblema',
      body: body,
      query: {'user_cod_usuario': uid},
    );
  }
}
