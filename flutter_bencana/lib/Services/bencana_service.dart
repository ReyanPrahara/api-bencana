import 'package:dio/dio.dart';
import '../models/bencana.dart';

class BencanaService {
  final Dio _dio = Dio();
  final String baseUrl = 'http://127.0.0.1:8000/api/bencana';

  Future<List<Bencana>> getBencana() async {
    final response = await _dio.get(baseUrl);
    return (response.data as List)
        .map((e) => Bencana.fromJson(e))
        .toList();
  }

  Future<void> createBencana(Map<String, dynamic> data) async {
    await _dio.post(baseUrl, data: data);
  }

  Future<void> updateBencana(int id, Map<String, dynamic> data) async {
    await _dio.put('$baseUrl/$id', data: data);
  }

  Future<void> deleteBencana(int id) async {
    await _dio.delete('$baseUrl/$id');
  }
}
