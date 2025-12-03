import 'package:flutter/material.dart';
import '../models/estudiante.dart';
import '../services/api_service.dart';

class ListadoScreen extends StatefulWidget {
  const ListadoScreen({super.key});

  @override
  State<ListadoScreen> createState() => _ListadoScreenState();
}

class _ListadoScreenState extends State<ListadoScreen> {
  late Future<List<Estudiante>> _futureEstudiantes;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  void _cargarDatos() {
    setState(() {
      _futureEstudiantes = ApiService.getEstudiantes();
    });
  }

  void _eliminar(String id) async {
    bool confirm = await showDialog(
      context: context, 
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar'),
        content: const Text('¿Eliminar estudiante?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('No')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Sí')),
        ],
      )
    ) ?? false;

    if (confirm) {
      await ApiService.deleteEstudiante(id);
      _cargarDatos(); // Recargar lista
    }
  }

  void _editar(Estudiante est) async {
    // Vamos a la pantalla de registro pasando el estudiante como argumento
    bool? recargar = await Navigator.pushNamed(
      context, 
      '/registro', 
      arguments: est
    ) as bool?;

    if (recargar == true) {
      _cargarDatos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Estudiantes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt),
            onPressed: () => Navigator.pushNamed(context, '/sensores'),
          )
        ],
      ),
      body: FutureBuilder<List<Estudiante>>(
        future: _futureEstudiantes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay estudiantes registrados.'));
          }

          final lista = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              children: [
                // 1. REQUISITO: LISTVIEW
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("Vista ListView", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: lista.length,
                  itemBuilder: (context, index) {
                    final est = lista[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: CircleAvatar(child: Text(est.nombre[0])),
                        title: Text('${est.apellido} ${est.nombre}'),
                        subtitle: Text('${est.carrera} - Sem: ${est.semestre}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => _editar(est)),
                            IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _eliminar(est.id!)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                
                const Divider(thickness: 2, height: 40),

                // 2. REQUISITO: TABLA
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("Vista Tabla", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Apellido')),
                      DataColumn(label: Text('Nombre')),
                      DataColumn(label: Text('Carrera')),
                    ],
                    rows: lista.map((est) => DataRow(cells: [
                      DataCell(Text(est.apellido)),
                      DataCell(Text(est.nombre)),
                      DataCell(Text(est.carrera)),
                    ])).toList(),
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          bool? recargar = await Navigator.pushNamed(context, '/registro') as bool?;
          if (recargar == true) _cargarDatos();
        },
      ),
    );
  }
}