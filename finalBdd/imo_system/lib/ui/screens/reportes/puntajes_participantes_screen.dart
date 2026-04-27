import 'package:flutter/material.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

/// Vista SQL: vista_puntajes_participantes
/// Muestra detalle por participante x problema con su puntaje.
class PuntajesParticipantesScreen extends StatefulWidget {
  const PuntajesParticipantesScreen({super.key});
  @override
  State<PuntajesParticipantesScreen> createState() => _S();
}

class _S extends State<PuntajesParticipantesScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.puntajesParticipantes();
  }

  Future<void> _refresh() async {
    setState(() => _future = _svc.puntajesParticipantes());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Puntajes por Participante',
      child: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: _future,
          builder: (_, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              return Center(child: Text('Error: ${snap.error}'));
            }
            final list = snap.data ?? [];
            if (list.isEmpty) {
              return const Center(
                child: Text('Sin datos en vista_puntajes_participantes'),
              );
            }
            final cols = list.first.keys.toList();
            return SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: [for (final c in cols) DataColumn(label: Text(c))],
                  rows: [
                    for (final r in list)
                      DataRow(cells: [
                        for (final c in cols) DataCell(Text('${r[c] ?? ''}')),
                      ]),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
