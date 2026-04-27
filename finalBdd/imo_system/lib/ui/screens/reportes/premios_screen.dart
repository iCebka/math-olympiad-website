import 'package:flutter/material.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

class PremiosScreen extends StatefulWidget {
  const PremiosScreen({super.key});
  @override
  State<PremiosScreen> createState() => _S();
}

class _S extends State<PremiosScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.premiosEdicion();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Premios por edición',
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          if (list.isEmpty) return const Center(child: Text('Sin datos'));
          final cols = list.first.keys.toList();
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: DataTable(
                columns: cols.map((c) => DataColumn(label: Text(c))).toList(),
                rows: list
                    .map((row) => DataRow(
                        cells: cols.map((c) => DataCell(Text('${row[c] ?? ''}'))).toList()))
                    .toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
