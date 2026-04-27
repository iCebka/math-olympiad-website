import 'package:flutter/material.dart';

import '../../../core/api_service.dart';
import '../../../models/entities.dart';
import '../../../services/catalog_service.dart';
import '../../common/main_layout.dart';

class PuntajesScreen extends StatefulWidget {
  const PuntajesScreen({super.key});
  @override
  State<PuntajesScreen> createState() => _PuntajesScreenState();
}

class _PuntajesScreenState extends State<PuntajesScreen> {
  final _svc = CatalogService();
  late Future<List<Puntaje>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.listPuntajes();
  }

  Future<void> _editPuntaje(Puntaje p) async {
    final ctrl = TextEditingController(text: p.puntaje.toStringAsFixed(0));
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Puntaje – Problema ${p.codProblema}'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Puntaje (0-7)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Guardar')),
        ],
      ),
    );
    if (ok != true) return;
    final n = double.tryParse(ctrl.text) ?? -1;
    if (n < 0 || n > 7) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Debe ser entre 0 y 7')));
      return;
    }
    try {
      await _svc.updatePuntaje(
        codParticipante: p.codParticipante,
        codPais: p.paisCodPais,
        codEdicion: p.edicionCodEdicion,
        codProblema: p.codProblema,
        body: {'puntaje': n, 'tutor_cod_revisor': p.tutorCodRevisor},
      );
      setState(() => _future = _svc.listPuntajes());
    } on ApiException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Puntajes',
      child: FutureBuilder<List<Puntaje>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Participante')),
                DataColumn(label: Text('País')),
                DataColumn(label: Text('Edición')),
                DataColumn(label: Text('Problema')),
                DataColumn(label: Text('Puntaje')),
                DataColumn(label: Text('Revisor')),
                DataColumn(label: Text('')),
              ],
              rows: list
                  .map((p) => DataRow(cells: [
                        DataCell(Text(p.codParticipante)),
                        DataCell(Text(p.paisCodPais)),
                        DataCell(Text(p.edicionCodEdicion)),
                        DataCell(Text(p.codProblema)),
                        DataCell(Text(p.puntaje.toStringAsFixed(0))),
                        DataCell(Text(p.tutorCodRevisor)),
                        DataCell(IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _editPuntaje(p),
                        )),
                      ]))
                  .toList(),
            ),
          );
        },
      ),
    );
  }
}
