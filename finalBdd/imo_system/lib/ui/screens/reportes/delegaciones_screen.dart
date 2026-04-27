import 'package:flutter/material.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

class DelegacionesScreen extends StatefulWidget {
  const DelegacionesScreen({super.key});
  @override
  State<DelegacionesScreen> createState() => _S();
}

class _S extends State<DelegacionesScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.delegacionesPais();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Delegaciones',
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          if (list.isEmpty) return const Center(child: Text('Sin datos'));
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: list.length,
            itemBuilder: (_, i) {
              final r = list[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text('${r['cod_pais'] ?? '?'}')),
                  title: Text('${r['nombre_pais'] ?? ''}'),
                  subtitle: Text(r.entries
                      .where((e) => e.key != 'nombre_pais' && e.key != 'cod_pais')
                      .map((e) => '${e.key}: ${e.value}')
                      .join(' • ')),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
