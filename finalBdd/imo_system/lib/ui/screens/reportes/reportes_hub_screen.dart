import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class _Card {
  final String title;
  final String desc;
  final IconData icon;
  final String route;
  const _Card(this.title, this.desc, this.icon, this.route);
}

class ReportesHubScreen extends StatelessWidget {
  const ReportesHubScreen({super.key});

  static const _cards = <_Card>[
    _Card('Ranking por Edición', 'Σ P1–P6, medalla por participante',
        Icons.emoji_events, '/reportes/ranking'),
    _Card('Puntajes por Participante', 'Desglose por problema y tutor revisor',
        Icons.list_alt, '/reportes/puntajes'),
    _Card('Delegaciones por País', 'Jefe, tutor y participantes',
        Icons.flag, '/reportes/delegaciones'),
    _Card('Problemas por Tema', 'Clasificación por tema y día',
        Icons.calculate, '/reportes/problemas'),
    _Card('Premios por Edición', 'Conteo de medallas y menciones',
        Icons.workspace_premium, '/reportes/premios'),
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cross = w > 1100 ? 3 : (w > 700 ? 2 : 1);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Reportes',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text(
              'Vistas SQL del backend transformadas en dashboards interactivos.',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _cards.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cross,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.8,
            ),
            itemBuilder: (_, i) {
              final c = _cards[i];
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => context.go(c.route),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(c.icon, color: const Color(0xFF1E3A8A), size: 32),
                        const SizedBox(height: 12),
                        Text(c.title,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(c.desc, style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
