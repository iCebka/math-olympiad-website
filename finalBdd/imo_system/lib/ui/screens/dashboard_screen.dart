import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../common/main_layout.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _Item(Icons.flag, 'Países', '/paises', Colors.blue),
      _Item(Icons.calendar_month, 'Ediciones', '/ediciones', Colors.indigo),
      _Item(Icons.school, 'Participantes', '/participantes', Colors.teal),
      _Item(Icons.grading, 'Puntajes', '/puntajes', Colors.orange),
      _Item(Icons.emoji_events, 'Ranking', '/reportes/ranking', Colors.amber),
      _Item(Icons.bar_chart, 'Reporte Puntajes', '/reportes/puntajes', Colors.deepPurple),
      _Item(Icons.groups, 'Delegaciones', '/reportes/delegaciones', Colors.green),
      _Item(Icons.pie_chart, 'Problemas', '/reportes/problemas', Colors.pink),
      _Item(Icons.workspace_premium, 'Premios', '/reportes/premios', Colors.brown),
    ];
    return MainLayout(
      title: 'Dashboard',
      child: GridView.count(
        crossAxisCount: MediaQuery.of(context).size.width > 800 ? 4 : 2,
        padding: const EdgeInsets.all(16),
        children: items
            .map((it) => Card(
                  child: InkWell(
                    onTap: () => context.go(it.route),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(it.icon, size: 48, color: it.color),
                        const SizedBox(height: 8),
                        Text(it.label, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final String label;
  final String route;
  final Color color;
  _Item(this.icon, this.label, this.route, this.color);
}
