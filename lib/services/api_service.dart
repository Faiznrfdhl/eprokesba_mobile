// lib/services/api_service.dart
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://abram-ipsilateral-unconsolably.ngrok-free.dev';// ✅ untuk Android emulator
  
  // static const String baseUrl = 'http://10.0.2.2:8000'; // Android emulator
  // static const String baseUrl = 'http://127.0.0.1:8000'; // iOS simulator
  // Login Pembeli
  static Future<Map<String, dynamic>> loginPembeli({
    required String noTelepon,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/api/login/pembeli/');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'no_telepon': noTelepon,
          'password': password,
        }),
      );

      final Map<String, dynamic> data;
      if (response.body.isNotEmpty) {
        data = jsonDecode(response.body);
      } else {
        data = {'message': 'No response body'};
      }
      data['statusCode'] = response.statusCode;
      return data;
    } catch (e) {
      return {
        'statusCode': -1,
        'error': 'Gagal koneksi ke server',
        'detail': e.toString(),
      };
    }
  }

  // Register Pembeli — hanya 1 fungsi, sesuai backend
  static Future<Map<String, dynamic>> registerPembeli({
    required String name,
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/api/register/pembeli/');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: jsonEncode({
          'nama': name,               
          'email': email,
          'password': password,
          'alamat': 'Belum diisi',    
          'no_telepon': '081234567890',
        }),
      );

      final Map<String, dynamic> data;
      if (response.body.isNotEmpty) {
        data = jsonDecode(response.body);
      } else {
        data = {'message': 'Registrasi sukses (no response)'};
      }
      data['statusCode'] = response.statusCode;
      return data;
    } catch (e) {
      return {
        'statusCode': -1,
        'error': 'Gagal koneksi ke server',
        'detail': e.toString(),
      };
    }
  }
  
  //API PRODUK
  static Future<List<dynamic>> getProducts() async {
    final url = Uri.parse('$baseUrl/api/produk/');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true', // 👈 ini biar ngrok gak munculin warning
          'User-Agent': 'FlutterApp/1.0',       // ✅ cadangan
        },
      );

      // 🔍 Debug: lihat response di console
      print('[DEBUG] Status: ${response.statusCode}');
      final preview = response.body.substring(0, min(150, response.body.length).toInt());
      print('[DEBUG] Body preview: $preview...');

      // 🛡️ Deteksi halaman warning ngrok (HTML)
      if (response.body.trim().startsWith('<') || response.body.contains('ngrok-free.dev')) {
        print('[ERROR] Ngrok warning page detected! Pastikan header terkirim.');
        return [];
      }

      if (response.statusCode == 200) {
        final dynamic data = jsonDecode(response.body);
        if (data is List) {
          return data;
        } else {
          print('[ERROR] Response bukan list: $data');
          return [];
        }
      } else {
        print('[ERROR] HTTP ${response.statusCode}: ${response.body}');
        return [];
      }
    } catch (e, stack) {
      print('[FATAL] getProducts error: $e');
      print(stack);
      return [];
    }
  }
}