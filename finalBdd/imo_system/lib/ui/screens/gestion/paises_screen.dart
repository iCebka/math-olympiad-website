import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/api_service.dart';
import '../../../models/entities.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/catalog_service.dart';
import '../../common/main_layout.dart';

class PaisesScreen extends StatefulWidget {
  const PaisesScreen({super.key});
  @override
  State<PaisesScreen> createState() => _PaisesScreenState();
}

class _PaisesScreenState extends State<PaisesScreen> {
  final _svc = CatalogService();
  late Future<List<Pais>> _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() => setState(() {
        _future = _svc.listPaises();
      });

  Future<void> _showForm() async {
    final cod = TextEditingController();
    final nom = TextEditingController();
    final idi = TextEditingController(text: 'Español');
    final con = TextEditingController(text: 'América');
    final mail = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nuevo País'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
                controller: cod,
                decoration:
                    const InputDecoration(labelText: 'Cód País (ej: EC)')),
            TextField(
                controller: nom,
                decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(
                controller: idi,
                decoration: const InputDecoration(labelText: 'Idioma')),
            TextField(
                controller: con,
                decoration: const InputDecoration(labelText: 'Continente')),
            TextField(
                controller: mail,
                decoration: const InputDecoration(labelText: 'Contacto')),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Crear')),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _svc.createPais({
        'cod_pais': cod.text.trim(),
        'nombre_pais': nom.text.trim(),
        'idioma': idi.text.trim(),
        'continente': con.text.trim(),
        'contacto_pais': mail.text.trim(),
      });
      _reload();
    } on ApiException catch (e) {
      _snack(e.message);
    }
  }

  void _snack(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  @override
  Widget build(BuildContext context) {
    final isAdmin = context.watch<AuthProvider>().user?.isAdmin ?? false;
    return MainLayout(
      title: 'Países',
      child: Stack(children: [
        FutureBuilder<List<Pais>>(
          future: _future,
          builder: (_, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError)
              return Center(child: Text('Error: ${snap.error}'));
            final list = snap.data ?? [];
            return Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                columns: const [
                  DataColumn(label: Text('Código')),
                  DataColumn(label: Text('Nombre')),
                  DataColumn(label: Text('Idioma')),
                  DataColumn(label: Text('Continente')),
                  DataColumn(label: Text('Contacto')),
                  DataColumn(label: Text('')),
                ],
                rows: list
                    .map((p) => DataRow(cells: [
                          DataCell(Text(p.codPais)),
                          DataCell(Text(p.nombrePais ?? '')),
                          DataCell(Text(p.idioma ?? '')),
                          DataCell(Text(p.continente ?? '')),
                          DataCell(Text(p.contactoPais ?? '')),
                          DataCell(isAdmin
                              ? IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                  onPressed: () async {
                                    try {
                                      await _svc.deletePais(p.codPais);
                                      _reload();
                                    } on ApiException catch (e) {
                                      _snack(e.message);
                                    }
                                  },
                                )
                              : const SizedBox()),
                        ]))
                    .toList(),
              ),
              ),
            );
          },
        ),
        if (isAdmin)
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Nuevo País'),
              onPressed: _showForm,
            ),
          ),
      ]),
    );
  }
}
