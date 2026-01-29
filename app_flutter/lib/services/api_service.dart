import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_constants.dart';

class ApiService {
  // Cliente persistente para velocidad
  final http.Client _client = http.Client();

  // 1. Enviar Predicción
  Future<double> predictScore(Map<String, dynamic> data) async {
    try {
      final response = await _client.post(
        Uri.parse('${AppConstants.serverUrl}/predict'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body)['score'];
      } else {
        throw Exception('Error del servidor: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión. Verifica Ngrok.');
    }
  }

  // 2. Obtener Historial
  Future<List<dynamic>> getHistory() async {
    try {
      final response = await _client.get(Uri.parse('${AppConstants.serverUrl}/history'));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Error al cargar historial');
      }
    } catch (e) {
      throw Exception('Error de red al buscar historial');
    }
  }

  void dispose() {
    _client.close();
  }
}