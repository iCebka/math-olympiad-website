import 'package:flutter/material.dart';

import '../../../services/reportes_service.dart';
import '../../common/main_layout.dart';

/// Vista SQL: vista_soluciones_problema
/// Muestra el enunciado de cada problema y la solución oficial registrada
/// usando paneles expandibles (ExpansionTile).
class SolucionesScreen extends StatefulWidget {
  const SolucionesScreen({super.key});
  @override
  State<SolucionesScreen> createState() => _S();
}

class _S extends State<SolucionesScreen> {
  final _svc = ReportesService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.soluciones();
  }

  Future<void> _refresh() async {
    setState(() => _future = _svc.soluciones());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Soluciones (vista_soluciones_problema)',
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
                child: Text('Sin datos en vista_soluciones_problema'),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final r = list[i];
                final codProblema =
                    (r['cod_problema'] ?? r['codigo_problema'] ?? '').toString();
                final tema = (r['nombre_tema'] ?? r['tema'] ?? '').toString();
                final enunciado =
                    (r['enunciado'] ?? r['descripcion_problema'] ?? '').toString();
                final solucion =
                    (r['solucion'] ?? r['descripcion_solucion'] ?? '').toString();
                final autor = (r['autor'] ?? r['nombre_autor'] ?? '').toString();

                return Card(
                  elevation: 1,
                  child: ExpansionTile(
                    leading: const Icon(Icons.menu_book),
                    title: Text(
                      'Problema $codProblema'
                      '${tema.isNotEmpty ? ' • $tema' : ''}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: autor.isNotEmpty ? Text('Autor: $autor') : null,
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Enunciado',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(enunciado.isEmpty ? '(sin enunciado)' : enunciado),
                      const Divider(height: 24),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Solución oficial',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(solucion.isEmpty ? '(sin solución registrada)' : solucion),
                      const SizedBox(height: 12),
                      // Mostrar cualquier campo extra de la vista
                      ...r.entries
                          .where((e) => ![
                                'cod_problema',
                                'codigo_problema',
                                'nombre_tema',
                                'tema',
                                'enunciado',
                                'descripcion_problema',
                                'solucion',
                                'descripcion_solucion',
                                'autor',
                                'nombre_autor',
                              ].contains(e.key))
                          .map((e) => Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  '${e.key}: ${e.value ?? ''}',
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black54),
                                ),
                              )),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
