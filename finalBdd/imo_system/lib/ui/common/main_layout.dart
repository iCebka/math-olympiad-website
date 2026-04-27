import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

class MainLayout extends StatelessWidget {
  final String title;
  final Widget child;
  const MainLayout({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(child: Text('${user.username} (${user.rol})')),
            ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (context.mounted) context.go('/login');
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('IMO System', style: TextStyle(fontSize: 22))),
            _tile(context, Icons.dashboard, 'Dashboard', '/'),
            const Divider(),
            const ListTile(title: Text('Gestión', style: TextStyle(fontWeight: FontWeight.bold))),
            _tile(context, Icons.flag, 'Países', '/paises'),
            _tile(context, Icons.calendar_month, 'Ediciones', '/ediciones'),
            _tile(context, Icons.school, 'Participantes', '/participantes'),
            _tile(context, Icons.grading, 'Puntajes', '/puntajes'),
            const Divider(),
            const ListTile(title: Text('Reportes', style: TextStyle(fontWeight: FontWeight.bold))),
            _tile(context, Icons.emoji_events, 'Ranking', '/reportes/ranking'),
            _tile(context, Icons.bar_chart, 'Puntajes (país)', '/reportes/puntajes'),
            _tile(context, Icons.table_chart, 'Puntajes participantes', '/reportes/puntajes-participantes'),
            _tile(context, Icons.groups, 'Delegaciones', '/reportes/delegaciones'),
            _tile(context, Icons.pie_chart, 'Problemas (tema/edición)', '/reportes/problemas'),
            _tile(context, Icons.menu_book, 'Soluciones', '/reportes/soluciones'),
            _tile(context, Icons.workspace_premium, 'Premios', '/reportes/premios'),
          ],
        ),
      ),
      body: child,
    );
  }

  Widget _tile(BuildContext c, IconData i, String l, String r) => ListTile(
        leading: Icon(i),
        title: Text(l),
        onTap: () {
          Navigator.pop(c);
          c.go(r);
        },
      );
}
