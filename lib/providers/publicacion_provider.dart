import 'package:flutter/material.dart';
import '../models/publicacion.dart';
import '../models/usuario.dart';
import '../services/api_service.dart';

class PublicacionProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Publicacion> publicaciones = [];
  List<Usuario> usuarios = [];
  bool isLoading = false;
  String? errorMessage;

  PublicacionProvider() {
    fetchData();
  }

  Future<void> fetchData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final pubResult = await _apiService.getPublicaciones();
      final usrResult = await _apiService.getUsuarios();
      publicaciones = pubResult;
      usuarios = usrResult;
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  String getAutorNombre(int id) {
    try {
      final usr = usuarios.firstWhere((u) => u.usuarioId == id);
      return usr.nombreUsuario;
    } catch (e) {
      return 'Autor Desconocido ($id)';
    }
  }

  Future<void> fetchPublicaciones() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      publicaciones = await _apiService.getPublicaciones();
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  Future<Publicacion?> getPublicacionById(int id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final pub = await _apiService.getPublicacionById(id);
      isLoading = false;
      notifyListeners();
      return pub;
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
      return null;
    }
  }

  Future<bool> createPublicacion(Publicacion publicacion) async {
    isLoading = true;
    notifyListeners();
    try {
      await _apiService.createPublicacion(publicacion);
      await fetchPublicaciones();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updatePublicacion(int id, Publicacion publicacion) async {
    isLoading = true;
    notifyListeners();
    try {
      await _apiService.updatePublicacion(id, publicacion);
      await fetchPublicaciones();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePublicacion(int id) async {
    isLoading = true;
    notifyListeners();
    try {
      await _apiService.deletePublicacion(id);
      await fetchPublicaciones();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
