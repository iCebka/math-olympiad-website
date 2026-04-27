import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/api_service.dart';
import '../../../models/entities.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/catalog_service.dart';
import '../../common/main_layout.dart';

class EdicionesScreen extends StatefulWidget {
  const EdicionesScreen({super.key});
  @override
  State<EdicionesScreen> createState() => _EdicionesScreenState();
}

class _EdicionesScreenState extends State<EdicionesScreen> {
  final _svc = CatalogService();
  late Future<_Bundle> _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _future = () async {
      final eds = await _svc.listEdiciones();
      final pais = await _svc.listPaises();
      final ciu = await _svc.listCiudades();
      return _Bundle(eds, pais, ciu);
    }();
    setState(() {});
  }

  Future<void> _showForm(_Bundle b) async {
    final cod = TextEditingController();
    final anio = TextEditingController(text: '2026');
    final fi = TextEditingController(text: '2026-07-15');
    final ff = TextEditingController(text: '2026-07-22');
    final mail = TextEditingController();
    String? paisSel = b.paises.isNotEmpty ? b.paises.first.codPais : null;
    String? ciudadSel = b.ciudades.isNotEmpty ? b.ciudades.first.codCiudad : null;

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => StatefulBuilder(builder: (ctx, setS) {
        return AlertDialog(
          title: const Text('Nueva Edición'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(controller: cod, decoration: const InputDecoration(labelText: 'Cód edición')),
              TextField(controller: anio, decoration: const InputDecoration(labelText: 'Año'),
                  keyboardType: TextInputType.number),
              TextField(controller: fi, decoration: const InputDecoration(labelText: 'Fecha inicio (YYYY-MM-DD)')),
              TextField(controller: ff, decoration: const InputDecoration(labelText: 'Fecha fin (YYYY-MM-DD)')),
              TextField(controller: mail, decoration: const InputDecoration(labelText: 'Contacto')),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: paisSel,
                decoration: const InputDecoration(labelText: 'País anfitrión'),
                items: b.paises
                    .map((p) => DropdownMenuItem(value: p.codPais, child: Text('${p.codPais} – ${p.nombrePais}')))
                    .toList(),
                onChanged: (v) => setS(() => paisSel = v),
              ),
              DropdownButtonFormField<String>(
                value: ciudadSel,
                decoration: const InputDecoration(labelText: 'Ciudad anfitriona'),
                items: b.ciudades
                    .map((c) => DropdownMenuItem(value: c.codCiudad, child: Text('${c.codCiudad} – ${c.nombreCiudad}')))
                    .toList(),
                onChanged: (v) => setS(() => ciudadSel = v),
              ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Crear')),
          ],
        );
      }),
    );
    if (ok != true) return;
    try {
      await _svc.createEdicion({
        'cod_edicion': cod.text.trim(),
        'anio': int.tryParse(anio.text) ?? 0,
        'fecha_inicio': fi.text.trim(),
        'fecha_fin': ff.text.trim(),
        'contacto_edicion': mail.text.trim(),
        'pais_cod_anfitrion': paisSel,
        'ciudad_cod_anfitrion': ciudadSel,
      });
      _reload();
    } on ApiException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = context.watch<AuthProvider>().user?.isAdmin ?? false;
    return MainLayout(
      title: 'Ediciones',
      child: FutureBuilder<_Bundle>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final b = snap.data!;
          return Stack(children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                columns: const [
                  DataColumn(label: Text('Código')),
                  DataColumn(label: Text('Año')),
                  DataColumn(label: Text('Fecha Inicio')),
                  DataColumn(label: Text('Fecha Fin')),
                  DataColumn(label: Text('País')),
                  DataColumn(label: Text('Ciudad')),
                  DataColumn(label: Text('')),
                ],
                rows: b.ediciones
                    .map((e) => DataRow(cells: [
                          DataCell(Text(e.codEdicion)),
                          DataCell(Text('${e.anio ?? ''}')),
                          DataCell(Text(e.fechaInicio ?? '')),
                          DataCell(Text(e.fechaFin ?? '')),
                          DataCell(Text(e.paisCodAnfitrion)),
                          DataCell(Text(e.ciudadCodAnfitrion)),
                          DataCell(isAdmin
                              ? IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () async {
                                    try {
                                      await _svc.deleteEdicion(e.codEdicion);
                                      _reload();
                                    } on ApiException catch (ex) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text(ex.message)));
                                    }
                                  },
                                )
                              : const SizedBox()),
                        ]))
                    .toList(),
              ),
            ),
            ),
            if (isAdmin)
              Positioned(
                right: 16, bottom: 16,
                child: FloatingActionButton.extended(
                  icon: const Icon(Icons.add),
                  label: const Text('Nueva Edición'),
                  onPressed: () => _showForm(b),
                ),
              ),
          ]);
        },
      ),
    );
  }
}

class _Bundle {
  final List<Edicion> ediciones;
  final List<Pais> paises;
  final List<Ciudad> ciudades;
  _Bundle(this.ediciones, this.paises, this.ciudades);
}
