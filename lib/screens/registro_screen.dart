import 'package:flutter/material.dart';
import '../models/estudiante.dart';
import '../services/api_service.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _carreraCtrl = TextEditingController();
  final _semestreCtrl = TextEditingController();
  
  Estudiante? estudianteEditar; // Si es null, estamos creando. Si tiene datos, editamos.
  bool _isLoading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Recibir argumentos si venimos de "Editar"
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Estudiante) {
      estudianteEditar = args;
      _nombreCtrl.text = estudianteEditar!.nombre;
      _apellidoCtrl.text = estudianteEditar!.apellido;
      _carreraCtrl.text = estudianteEditar!.carrera;
      _semestreCtrl.text = estudianteEditar!.semestre.toString();
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final nuevoEst = Estudiante(
      id: estudianteEditar?.id, // Mantiene el ID si editamos
      nombre: _nombreCtrl.text,
      apellido: _apellidoCtrl.text,
      carrera: _carreraCtrl.text,
      semestre: int.parse(_semestreCtrl.text),
    );

    bool exito;
    if (estudianteEditar == null) {
      // Crear
      exito = await ApiService.createEstudiante(nuevoEst);
    } else {
      // Actualizar
      exito = await ApiService.updateEstudiante(nuevoEst);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (exito) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Operación exitosa')),
        );
        Navigator.pop(context, true); // Regresar true para recargar la lista
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error en el servidor')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(estudianteEditar == null ? 'Nuevo Estudiante' : 'Editar Estudiante'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _apellidoCtrl,
                decoration: const InputDecoration(labelText: 'Apellido'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _carreraCtrl,
                decoration: const InputDecoration(labelText: 'Carrera'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _semestreCtrl,
                decoration: const InputDecoration(labelText: 'Semestre (Número)'),
                keyboardType: TextInputType.number,
                // Validación estricta de números
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Requerido';
                  if (int.tryParse(v.trim()) == null) return 'Ingrese solo números válidos';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton.icon(
                      onPressed: _guardar,
                      icon: const Icon(Icons.save),
                      label: const Text('GUARDAR'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white
                      ),
                    )
            ],
          ),
        ),
      ),
    );
  }
}