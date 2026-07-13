import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/publicacion.dart';
import '../models/usuario.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {
  final String baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://app-api-publicaciones.onrender.com/api';

  Future<List<Usuario>> getUsuarios() async {
    final response = await http.get(Uri.parse('$baseUrl/usuarios'));
    if (response.statusCode == 200) {
      final List<dynamic> decodedData = json.decode(response.body);
      return decodedData.map((item) => Usuario.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar usuarios');
    }
  }

  Future<List<Publicacion>> getPublicaciones() async {
    final response = await http.get(Uri.parse('$baseUrl/publicaciones'));
    if (response.statusCode == 200) {
      final List<dynamic> decodedData = json.decode(response.body);
      return decodedData.map((item) => Publicacion.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar publicaciones');
    }
  }

  Future<Publicacion> getPublicacionById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/publicaciones/$id'));
    if (response.statusCode == 200) {
      final decodedData = json.decode(response.body);
      return Publicacion.fromJson(decodedData);
    } else {
      throw Exception('Error al buscar la publicación');
    }
  }

  Future<void> createPublicacion(Publicacion publicacion) async {
    final response = await http.post(
      Uri.parse('$baseUrl/publicaciones'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(publicacion.toJson()),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Error al crear publicación');
    }
  }

  Future<void> updatePublicacion(int id, Publicacion publicacion) async {
    final response = await http.put(
      Uri.parse('$baseUrl/publicaciones/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(publicacion.toJson()),
    );
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al actualizar publicación');
    }
  }

  Future<void> deletePublicacion(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/publicaciones/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar publicación');
    }
  }
}
