import 'package:dio/dio.dart';
import '../constants/api_constants.dart';

class ApiService {
  final Dio _dio;
  ApiService([Dio? dio]) : _dio = dio ?? Dio();

  Future<List<dynamic>> searchMealsByName(String name) async {
    try {
      final response = await _dio.get('${ApiConstants.searchByName}$name');
      final data = response.data;
      if (data == null) throw Exception('Respuesta vacía');
      final meals = data['meals'];
      if (meals == null) return [];
      return meals as List<dynamic>;
    } on DioError catch (e) {
      final message = e.response?.statusMessage ?? e.message;
      throw Exception('Error en la petición: $message');
    } catch (e) {
      throw Exception('Error inesperado: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>?> lookupById(String id) async {
    try {
      final response = await _dio.get('${ApiConstants.lookupById}$id');
      final data = response.data;
      if (data == null) throw Exception('Respuesta vacía');
      final meals = data['meals'] as List<dynamic>?;
      if (meals == null || meals.isEmpty) return null;
      return meals.first as Map<String, dynamic>;
    } on DioError catch (e) {
      final message = e.response?.statusMessage ?? e.message;
      throw Exception('Error en la petición: $message');
    } catch (e) {
      throw Exception('Error inesperado: ${e.toString()}');
    }
  }
}
