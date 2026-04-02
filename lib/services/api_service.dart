import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';
import 'package:doctor_admin/config/config.dart';


class ApiService {
  static const String baseUrl = AppConfig.baseUrl;
  final AuthService _authService = AuthService();

  Future<Map<String, String>> _getHeaders() async {
    final token = await _authService.getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${token ?? ''}',
    };
  }

  // Doctor APIs
  Future<List<dynamic>> getDoctors() async {
    try {
      print('GET doctors from: $baseUrl/doctors');
      final response = await http.get(Uri.parse('$baseUrl/doctors'))
          .timeout(const Duration(seconds: 15));
      print('GET doctors status: ${response.statusCode}');
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Error fetching doctors: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> addDoctor(Map<String, dynamic> doctorData) async {
    try {
      final headers = await _getHeaders();
      print('POST add doctor to: $baseUrl/doctors');
      print('Headers: $headers');
      print('Body: ${jsonEncode(doctorData)}');

      final response = await http.post(
        Uri.parse('$baseUrl/doctors'),
        headers: headers,
        body: jsonEncode(doctorData),
      ).timeout(const Duration(seconds: 15));

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      final Map<String, dynamic> body = jsonDecode(response.body);
      return {
        'success': response.statusCode == 201,
        'message': body['message'] ?? (response.statusCode == 201 ? 'Success' : 'Failed to add doctor'),
      };
    } catch (e) {
      print('Error adding doctor: $e');
      return {'success': false, 'message': 'Network error or server unreachable'};
    }
  }

  Future<Map<String, dynamic>> updateDoctor(int id, Map<String, dynamic> doctorData) async {
    try {
      final headers = await _getHeaders();
      final response = await http.put(
        Uri.parse('$baseUrl/doctors/$id'),
        headers: headers,
        body: jsonEncode(doctorData),
      ).timeout(const Duration(seconds: 15));

      final Map<String, dynamic> body = jsonDecode(response.body);
      return {
        'success': response.statusCode == 200,
        'message': body['message'] ?? (response.statusCode == 200 ? 'Success' : 'Failed to update doctor'),
      };
    } catch (e) {
      print('Error updating doctor: $e');
      return {'success': false, 'message': 'Network error or server unreachable'};
    }
  }

  Future<bool> deleteDoctor(int id, String hospitalName) async {
    try {
      final headers = await _getHeaders();
      final response = await http.delete(
        Uri.parse('$baseUrl/doctors/$id?hospital_name=$hospitalName'),
        headers: headers,
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 200;
    } catch (e) {
      print('Error deleting doctor: $e');
      return false;
    }
  }

  // Categories API
  Future<List<dynamic>> getCategories() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/categories'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  Future<bool> addCategory(String name, String imageUrl) async {
    try {
      final headers = await _getHeaders();
      final response = await http.post(
        Uri.parse('$baseUrl/categories'),
        headers: headers,
        body: jsonEncode({'name': name, 'image_url': imageUrl}),
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 201;
    } catch (e) {
      print('Error adding category: $e');
      return false;
    }
  }

  Future<bool> updateCategory(int id, String name, String imageUrl) async {
    try {
      final headers = await _getHeaders();
      final response = await http.put(
        Uri.parse('$baseUrl/categories/$id'),
        headers: headers,
        body: jsonEncode({'name': name, 'image_url': imageUrl}),
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 200;
    } catch (e) {
      print('Error updating category: $e');
      return false;
    }
  }

  Future<bool> deleteCategory(int id) async {
    try {
      final headers = await _getHeaders();
      final response = await http.delete(
        Uri.parse('$baseUrl/categories/$id'),
        headers: headers,
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 200;
    } catch (e) {
      print('Error deleting category: $e');
      return false;
    }
  }

  // Users API
  Future<List<dynamic>> getUsers({String? role}) async {
    try {
      final headers = await _getHeaders();
      String url = '$baseUrl/users';
      if (role != null) url += '?role=$role';

      final response = await http.get(Uri.parse(url), headers: headers)
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Error fetching users: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> updateUser(int id, Map<String, dynamic> data) async {
    try {
      final headers = await _getHeaders();
      final response = await http.put(
        Uri.parse('$baseUrl/users/$id'),
        headers: headers,
        body: jsonEncode(data),
      ).timeout(const Duration(seconds: 15));

      final Map<String, dynamic> body = jsonDecode(response.body);
      return {
        'success': response.statusCode == 200,
        'message': body['message'] ?? (response.statusCode == 200 ? 'Success' : 'Failed to update user'),
      };
    } catch (e) {
      print('Error updating user: $e');
      return {'success': false, 'message': 'Network error'};
    }
  }

  Future<Map<String, dynamic>> deleteUser(int id) async {
    try {
      final headers = await _getHeaders();
      final response = await http.delete(
        Uri.parse('$baseUrl/users/$id'),
        headers: headers,
      ).timeout(const Duration(seconds: 15));

      final Map<String, dynamic> body = jsonDecode(response.body);
      return {
        'success': response.statusCode == 200,
        'message': body['message'] ?? (response.statusCode == 200 ? 'Success' : 'Failed to delete user'),
      };
    } catch (e) {
      print('Error deleting user: $e');
      return {'success': false, 'message': 'Network error'};
    }
  }

  // Timings API
  Future<List<dynamic>> getTimings(int doctorId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/timings/$doctorId'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Error fetching timings: $e');
      return [];
    }
  }

  Future<bool> addTiming(int doctorId, Map<String, dynamic> timingData) async {
    try {
      final headers = await _getHeaders();
      final response = await http.post(
        Uri.parse('$baseUrl/timings/$doctorId'),
        headers: headers,
        body: jsonEncode(timingData),
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 201;
    } catch (e) {
      print('Error adding timing: $e');
      return false;
    }
  }

  // Appointment APIs
  Future<List<dynamic>> getAppointments() async {
    try {
      final headers = await _getHeaders();
      final response = await http.get(
        Uri.parse('$baseUrl/appointments'),
        headers: headers,
      ).timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Error fetching appointments: $e');
      return [];
    }
  }

  // Today's Availability API
  Future<Map<String, dynamic>> getAvailableToday() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/doctors/available-today'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {'available_count': 0, 'today_tickets_count': 0, 'doctors': []};
    } catch (e) {
      print('Error fetching today availability: $e');
      return {'available_count': 0, 'today_tickets_count': 0, 'doctors': []};
    }
  }

  // Hospital APIs
  Future<List<dynamic>> getHospitals() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/hospitals'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Error fetching hospitals: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> getHospitalById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/hospitals/$id'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {};
    } catch (e) {
      print('Error fetching hospital: $e');
      return {};
    }
  }

  Future<bool> addHospital(Map<String, dynamic> data) async {
    try {
      final headers = await _getHeaders();
      final response = await http.post(
        Uri.parse('$baseUrl/hospitals'),
        headers: headers,
        body: jsonEncode(data),
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 201;
    } catch (e) {
      print('Error adding hospital: $e');
      return false;
    }
  }

  Future<bool> updateHospital(int id, Map<String, dynamic> data) async {
    try {
      final headers = await _getHeaders();
      final response = await http.put(
        Uri.parse('$baseUrl/hospitals/$id'),
        headers: headers,
        body: jsonEncode(data),
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 200;
    } catch (e) {
      print('Error updating hospital: $e');
      return false;
    }
  }

  Future<bool> deleteHospital(int id) async {
    try {
      final headers = await _getHeaders();
      final response = await http.delete(
        Uri.parse('$baseUrl/hospitals/$id'),
        headers: headers,
      ).timeout(const Duration(seconds: 15));
      return response.statusCode == 200;
    } catch (e) {
      print('Error deleting hospital: $e');
      return false;
    }
  }
}
