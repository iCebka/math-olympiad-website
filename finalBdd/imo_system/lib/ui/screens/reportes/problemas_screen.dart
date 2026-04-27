import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

/// Vista SQL: vista_problemas_tema_edicion
/// Distribución temática (geometría, álgebra, combinatoria, teoría de números)
/// agrupada según el campo `nombre_tema` de la vista.
class ProblemasScreen extends StatefulWidget {
  const ProblemasScreen({super.key});
  @override
  State<ProblemasScreen> createState() => _S();
}

class _S extends State<ProblemasScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.problemasTemaEdicion();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Distribución temática (vista_problemas_tema_edicion)',
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          final Map<String, int> count = {};
          for (final r in list) {
            final t = (r['nombre_tema'] ?? r['tema'] ?? '?').toString();
            count[t] = (count[t] ?? 0) + 1;
          }
          if (count.isEmpty) {
            return const Center(
              child: Text('Sin datos en vista_problemas_tema_edicion'),
            );
          }
          final colors = [
            Colors.indigo,
            Colors.teal,
            Colors.orange,
            Colors.pink,
            Colors.green,
            Colors.amber,
          ];
          int i = 0;
          final sections = count.entries.map((e) {
            final c = colors[i++ % colors.length];
            return PieChartSectionData(
              value: e.value.toDouble(),
              title: '${e.key}\n${e.value}',
              color: c,
              radius: 110,
              titleStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            );
          }).toList();

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Expanded(
                  flex: 3,
                  child: PieChart(
                    PieChartData(sections: sections, sectionsSpace: 2),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        for (final c in list.first.keys)
                          DataColumn(label: Text(c)),
                      ],
                      rows: [
                        for (final r in list)
                          DataRow(cells: [
                            for (final c in list.first.keys)
                              DataCell(Text('${r[c] ?? ''}')),
                          ]),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
