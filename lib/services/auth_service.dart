import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:doctor_admin/config/config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String baseUrl = AppConfig.baseUrl;

  // Store JWT in SharedPreferences for simplicity in a web/emulator environment
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('jwt_token');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = '$baseUrl/auth/login';
    try {
      print('--- LOGIN ATTEMPT ---');
      print('URL: $url');
      print('Payload: {"email": "$email", ...}');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      ).timeout(const Duration(seconds: 15));

      print('Response Status: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await saveToken(data['token']);
        return {'success': true};
      } else {
        final data = jsonDecode(response.body);
        return {'success': false, 'message': data['message'] ?? 'Invalid credentials'};
      }
    } on TimeoutException {
      print('Error: Connection timed out');
      return {'success': false, 'message': 'Connection timed out. Check if server is running and firewall allows port 3000.'};
    } on SocketException catch (e) {
      print('Error: SocketException - $e');
      return {'success': false, 'message': 'Network error. Make sure your phone can reach $baseUrl.'};
    } catch (e) {
      print('Login error: $e');
      return {'success': false, 'message': 'An unexpected error occurred: $e'};
    }
  }

  Future<bool> updateSettings(
    String name,
    String email,
    String currentPassword, {
    String? newPassword,
  }) async {
    try {
      final token = await getToken();
      if (token == null) return false;

      final body = {
        'name': name,
        'email': email,
        'currentPassword': currentPassword,
      };
      if (newPassword != null && newPassword.isNotEmpty) {
        body['newPassword'] = newPassword;
      }

      final response = await http.put(
        Uri.parse('$baseUrl/auth/update'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Update settings error: $e');
      return false;
    }
  }
}
