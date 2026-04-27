import 'package:flutter/material.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

/// Pantalla de Participantes basada en la vista SQL `vista_participantes_edicion`.
/// Muestra: nombre completo, país, edición y rol del participante en cada edición.
class ParticipantesScreen extends StatefulWidget {
  const ParticipantesScreen({super.key});
  @override
  State<ParticipantesScreen> createState() => _ParticipantesScreenState();
}

class _ParticipantesScreenState extends State<ParticipantesScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.participantesEdicion();
  }

  Future<void> _refresh() async {
    setState(() => _future = _svc.participantesEdicion());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Participantes por Edición',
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
              return const Center(child: Text('Sin datos en vista_participantes_edicion'));
            }

            // Detectar columnas dinámicamente para soportar variaciones de la vista.
            final cols = list.first.keys.toList();

            return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: [
                    for (final c in cols) DataColumn(label: Text(c)),
                  ],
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
