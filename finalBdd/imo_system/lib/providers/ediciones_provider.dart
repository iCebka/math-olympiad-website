import 'package:flutter/material.dart';

import '../core/api_service.dart';
import '../models/competencia.dart';
import '../services/ediciones_service.dart';

class EdicionesProvider extends ChangeNotifier {
  final EdicionesService _service = EdicionesService();

  List<Edicion> _items = [];
  bool _loading = false;
  String? _error;

  List<Edicion> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.list();
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> create(Map<String, dynamic> body) async {
    try {
      await _service.create(body);
      await load();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> update(int id, Map<String, dynamic> body) async {
    try {
      await _service.update(id, body);
      await load();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> remove(int id) async {
    try {
      await _service.delete(id);
      await load();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    }
  }
}
