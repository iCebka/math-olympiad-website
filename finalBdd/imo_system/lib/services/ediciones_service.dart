import '../core/api_service.dart';
import '../models/competencia.dart';

class EdicionesService {
  final _api = ApiService.instance;

  Future<List<Edicion>> list() async {
    final data = await _api.get('/ediciones') as List;
    return data.map((e) => Edicion.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Edicion> create(Map<String, dynamic> body) async {
    final data = await _api.post('/ediciones', body: body) as Map<String, dynamic>;
    return Edicion.fromJson(data);
  }

  Future<Edicion> update(int id, Map<String, dynamic> body) async {
    final data = await _api.put('/ediciones/$id', body: body) as Map<String, dynamic>;
    return Edicion.fromJson(data);
  }

  Future<void> delete(int id) => _api.delete('/ediciones/$id');
}
