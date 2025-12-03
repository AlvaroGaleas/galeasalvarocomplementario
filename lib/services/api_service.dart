import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/estudiante.dart';

class ApiService {

  static const String _baseUrl = 'https://crudcrud.com/api/f30f9f77fee24a16bf5f6afb2fe59313';
  static const String _endpoint = '/estudiantes';

  // GET: Obtener todos
  static Future<List<Estudiante>> getEstudiantes() async {
    final response = await http.get(Uri.parse('$_baseUrl$_endpoint'));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => Estudiante.fromJson(item)).toList();
    } else {
      throw Exception('Fallo al cargar estudiantes');
    }
  }

  // POST: Crear nuevo
  static Future<bool> createEstudiante(Estudiante est) async {
    final response = await http.post(
      Uri.parse('$_baseUrl$_endpoint'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(est.toJson()),
    );
    return response.statusCode == 201;
  }

  // PUT: Actualizar existente
  static Future<bool> updateEstudiante(Estudiante est) async {
    
    final url = '$_baseUrl$_endpoint/${est.id}';
    
    
    final response = await http.put(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(est.toJson()),
    );
    return response.statusCode == 200;
  }

  // DELETE: Eliminar
  static Future<bool> deleteEstudiante(String id) async {
    final url = '$_baseUrl$_endpoint/$id';
    final response = await http.delete(Uri.parse(url));
    return response.statusCode == 200;
  }
}
