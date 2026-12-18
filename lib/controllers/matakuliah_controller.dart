// lib/controllers/matakuliah_controller.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/mata_kuliah.dart';

class ApiService {
  // Emulator Android Studio:
  final String baseUrl = 'http://127.0.0.1:8000/api/mata-kuliah';
  // Flutter run di Chrome/Windows, gunakan salah satu ini:
  // final String baseUrl = 'http://127.0.0.1:8000/api/mata-kuliah';
  // final String baseUrl = 'http://mahasiswa-api.test/api/mata-kuliah';

  static const _headers = <String, String>{
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
  };

  Future<List<MataKuliah>> fetchMataKuliah() async {
    final response = await http.get(Uri.parse(baseUrl), headers: _headers);
    if (response.statusCode == 200) {
      final List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => MataKuliah.fromJson(data)).toList();
    } else {
      throw Exception('Gagal memuat data mata kuliah');
    }
  }

  Future<MataKuliah> createMataKuliah(MataKuliah mataKuliah) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: _headers,
      body: json.encode(mataKuliah.toJson()),
    );
    if (response.statusCode == 201) {
      return MataKuliah.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal menyimpan data mata kuliah');
    }
  }

  Future<MataKuliah> updateMataKuliah(int id, MataKuliah mataKuliah) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: _headers,
      body: json.encode(mataKuliah.toJson()),
    );
    if (response.statusCode == 200) {
      return MataKuliah.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal mengubah data mata kuliah');
    }
  }

  Future<void> deleteMataKuliah(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
      headers: _headers,
    );
    if (response.statusCode != 204) {
      throw Exception('Gagal menghapus data mata kuliah');
    }
  }
}