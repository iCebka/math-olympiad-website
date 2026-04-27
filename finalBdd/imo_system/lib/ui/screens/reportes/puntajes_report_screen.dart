import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

class PuntajesReportScreen extends StatefulWidget {
  const PuntajesReportScreen({super.key});
  @override
  State<PuntajesReportScreen> createState() => _S();
}

class _S extends State<PuntajesReportScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.puntajesParticipantes();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Puntajes por país',
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          // Acumulamos puntaje por país
          final Map<String, double> agg = {};
          for (final r in list) {
            final pais = (r['nombre_pais'] ?? r['cod_pais'] ?? '?').toString();
            final p = (r['puntaje'] as num?)?.toDouble() ?? 0;
            agg[pais] = (agg[pais] ?? 0) + p;
          }
          final keys = agg.keys.toList();
          if (keys.isEmpty) return const Center(child: Text('Sin datos'));
          final maxY = (agg.values.reduce((a, b) => a > b ? a : b)) * 1.2;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: BarChart(
              BarChartData(
                maxY: maxY,
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (v, _) {
                        final i = v.toInt();
                        if (i < 0 || i >= keys.length) return const SizedBox();
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(keys[i], style: const TextStyle(fontSize: 11)),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (int i = 0; i < keys.length; i++)
                    BarChartGroupData(x: i, barRods: [
                      BarChartRodData(toY: agg[keys[i]]!, width: 22, color: Colors.indigo),
                    ]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
