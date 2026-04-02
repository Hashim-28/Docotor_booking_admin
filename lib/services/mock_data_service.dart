import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';
import 'api_service.dart';

class MockDataService extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Doctor> _doctors = [];
  List<Appointment> _appointments = [];
  List<Map<String, dynamic>> _categories = [];
  List<Map<String, dynamic>> _hospitals = [];
  int _availableDoctorsToday = 0;
  int _todayTicketsCount = 0;
  List<Map<String, dynamic>> _todayDoctorsData = [];

  MockDataService() {
    _fetchDoctors();
    _fetchAppointments();
    fetchCategories();
    fetchHospitals();
    fetchTodaySummary();
  }

  Future<void> _fetchAppointments() async {
    final apps = await _apiService.getAppointments();
    _appointments = apps.map<Appointment>((a) => Appointment.fromJson(a)).toList();
    notifyListeners();
  }

  Future<void> _fetchDoctors() async {
    final docs = await _apiService.getDoctors();
    _doctors = docs
        .map<Doctor>(
          (d) => Doctor(
            id: d['id'].toString(),
            userId: d['user_id'] ?? 0,
            fullName: d['name'] ?? '',
            specialty: d['category_name'] ?? 'General Physician',
            qualification: 'Exp: ${d['experience_years'] ?? 0} yrs',
            hospitalId: d['hospital_id'],
            hospitalName: d['hospital_name'] ?? '',
            fee: d['fee'] != null ? double.tryParse(d['fee'].toString()) ?? 0.0 : 0.0,
            email: d['email'] ?? '',
            phoneNumber: d['phone'] ?? '',
            password: '',
            slots: [
              TimeSlot(time: '09:00 AM'),
              TimeSlot(time: '11:00 AM'),
            ],
            isVerifiedWhatsApp: true,
            isBlocked: d['is_blocked'] ?? false,
          ),
        )
        .toList();
    notifyListeners();
  }

  List<Doctor> get doctors => _doctors;
  List<Appointment> get appointments => _appointments;
  List<Map<String, dynamic>> get categories => _categories;
  List<String> get categoryNames =>
      _categories.map((c) => c['name'] as String).toList();
  List<Map<String, dynamic>> get hospitals => _hospitals;
  List<String> get hospitalNames =>
      _hospitals.map((h) => h['name'] as String).toList();
  int get availableDoctorsToday => _availableDoctorsToday;
  int get todayTicketsCount => _todayTicketsCount;
  List<Map<String, dynamic>> get todayDoctorsData => _todayDoctorsData;

  Future<void> fetchTodaySummary() async {
    final data = await _apiService.getAvailableToday();
    _availableDoctorsToday = data['available_count'] ?? 0;
    _todayTicketsCount = data['today_tickets_count'] ?? 0;
    _todayDoctorsData = (data['doctors'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    final cats = await _apiService.getCategories();
    _categories = cats.cast<Map<String, dynamic>>();

    if (_categories.isEmpty) {
      final defaultNames = [
        'Cardiology',
        'Dermatology',
        'Neurology',
        'Pediatrics',
        'Orthopedics',
        'General Physician',
      ];
      _categories = defaultNames
          .asMap()
          .entries
          .map((e) => {'id': e.key, 'name': e.value})
          .toList();
    }
    notifyListeners();
  }

  Future<bool> addCategory(String name) async {
    final success = await _apiService.addCategory(
      name,
      'https://cdn-icons-png.flaticon.com/512/387/387561.png', // Default icon
    );
    if (success) {
      await fetchCategories();
    }
    return success;
  }

  Future<bool> updateCategory(int id, String name) async {
    final success = await _apiService.updateCategory(
      id,
      name,
      'https://cdn-icons-png.flaticon.com/512/387/387561.png', // Default icon
    );
    if (success) {
      await fetchCategories();
    }
    return success;
  }

  Future<bool> deleteCategory(int id) async {
    final success = await _apiService.deleteCategory(id);
    if (success) {
      await fetchCategories();
    }
    return success;
  }

  Future<void> fetchHospitals() async {
    final hosps = await _apiService.getHospitals();
    _hospitals = hosps.cast<Map<String, dynamic>>();
    notifyListeners();
  }

  Future<bool> addHospital(Map<String, dynamic> data) async {
    final success = await _apiService.addHospital(data);
    if (success) {
      await fetchHospitals();
    }
    return success;
  }

  Future<bool> updateHospital(int id, Map<String, dynamic> data) async {
    final success = await _apiService.updateHospital(id, data);
    if (success) {
      await fetchHospitals();
    }
    return success;
  }

  Future<bool> deleteHospital(int id) async {
    final success = await _apiService.deleteHospital(id);
    if (success) {
      await fetchHospitals();
    }
    return success;
  }

  Future<String?> addDoctor(Doctor doctor) async {
    final cat = _categories.firstWhere(
      (c) => c['name'] == doctor.specialty,
      orElse: () => <String, dynamic>{},
    );
    final hosp = _hospitals.firstWhere(
      (h) => h['name'] == doctor.hospitalName,
      orElse: () => <String, dynamic>{},
    );

    final result = await _apiService.addDoctor({
      'name': doctor.fullName,
      'email': doctor.email,
      'password': doctor.password.isNotEmpty ? doctor.password : 'Password123!',
      'phone': doctor.phoneNumber,
      'hospital_id': doctor.hospitalId ?? hosp['id'],
      'category_id': cat['id'],
      'about': doctor.specialty,
      'fee': doctor.fee,
    });
    if (result['success']) {
      await _fetchDoctors();
      return null;
    }
    return result['message'];
  }

  Future<String?> updateDoctor(Doctor updatedDoctor) async {
    final cat = _categories.firstWhere(
      (c) => c['name'] == updatedDoctor.specialty,
      orElse: () => <String, dynamic>{},
    );
    final hosp = _hospitals.firstWhere(
      (h) => h['name'] == updatedDoctor.hospitalName,
      orElse: () => <String, dynamic>{},
    );

    final result = await _apiService.updateDoctor(int.parse(updatedDoctor.id), {
      'name': updatedDoctor.fullName,
      'phone': updatedDoctor.phoneNumber,
      'hospital_id': updatedDoctor.hospitalId ?? hosp['id'],
      'category_id': cat['id'],
      'about': updatedDoctor.specialty,
      'fee': updatedDoctor.fee,
    });
    if (result['success']) {
      await _fetchDoctors();
      return null;
    }
    return result['message'];
  }

  Future<List<dynamic>> getUsers({String? role}) async {
    return await _apiService.getUsers(role: role);
  }

  Future<String?> toggleDoctorBlock(Doctor doctor) async {
    final result = await _apiService.updateUser(doctor.userId, {
      'isBlocked': !doctor.isBlocked,
    });
    if (result['success']) {
      await _fetchDoctors();
      return null;
    }
    return result['message'];
  }

  Future<String?> deleteDoctor(String id) async {
    final doctor = _doctors.firstWhere((d) => d.id == id);
    final result = await _apiService.deleteUser(doctor.userId);
    if (result['success']) {
      await _fetchDoctors();
      return null;
    }
    return result['message'];
  }

  Future<String?> toggleUserBlock(int userId, bool currentStatus) async {
    final result = await _apiService.updateUser(userId, {
      'isBlocked': !currentStatus,
    });
    return result['success'] ? null : result['message'];
  }

  Future<String?> deleteUser(int userId) async {
    final result = await _apiService.deleteUser(userId);
    return result['success'] ? null : result['message'];
  }

  void toggleSlot(String doctorId, int slotIndex) {
    // This is UI only for now until frontend implements timing objects fully
    final index = _doctors.indexWhere((d) => d.id == doctorId);
    if (index != -1 && slotIndex < _doctors[index].slots.length) {
      _doctors[index].slots[slotIndex].isBlocked =
          !_doctors[index].slots[slotIndex].isBlocked;
      notifyListeners();
    }
  }

  List<Appointment> searchAppointments(String query) {
    return _appointments
        .where(
          (a) =>
              a.id.toLowerCase().contains(query.toLowerCase()) ||
              a.patientCNIC.contains(query),
        )
        .toList();
  }

  int get totalDoctors => _doctors.length;
  int get appointmentsToday => _appointments
      .where(
        (a) =>
            a.dateTime.day == DateTime.now().day &&
            a.dateTime.month == DateTime.now().month &&
            a.dateTime.year == DateTime.now().year,
      )
      .length;
  int get pendingVerifications =>
      _doctors.where((d) => !d.isVerifiedWhatsApp).length;
}
