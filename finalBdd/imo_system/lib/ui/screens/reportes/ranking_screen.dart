import 'package:flutter/material.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});
  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.ranking();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Ranking',
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          if (list.isEmpty) return const Center(child: Text('Sin datos'));
          // Detectamos columnas dinámicamente
          final cols = list.first.keys.toList();
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: DataTable(
                sortAscending: true,
                columns: cols.map((c) => DataColumn(label: Text(c))).toList(),
                rows: list
                    .map((row) => DataRow(
                          cells: cols.map((c) => DataCell(Text('${row[c] ?? ''}'))).toList(),
                        ))
                    .toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
