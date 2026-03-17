import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';

class MockDataService extends ChangeNotifier {
  List<Doctor> _doctors = [
    Doctor(
      id: '1',
      fullName: 'Dr. Sarah Connor',
      specialty: 'Cardiology',
      qualification: 'MBBS, MD',
      clinicAddress: '123 Health Ave, New York',
      fee: 1500,
      email: 'sarah@doctor.com',
      phoneNumber: '03001234567',
      password: 'password123',
      isVerifiedWhatsApp: true,
      slots: [
        TimeSlot(time: '09:00 AM'),
        TimeSlot(time: '10:00 AM', isBlocked: true),
        TimeSlot(time: '11:00 AM'),
        TimeSlot(time: '02:00 PM'),
      ],
    ),
    Doctor(
      id: '2',
      fullName: 'Dr. James Smith',
      specialty: 'Dermatology',
      qualification: 'MBBS, FCPS',
      clinicAddress: '456 Skin Care St, Los Angeles',
      fee: 2000,
      email: 'james@doctor.com',
      phoneNumber: '03007654321',
      password: 'password456',
      isVerifiedWhatsApp: true,
      slots: [
        TimeSlot(time: '10:00 AM'),
        TimeSlot(time: '11:00 AM'),
        TimeSlot(time: '04:00 PM'),
      ],
    ),
  ];

  List<Appointment> _appointments = [
    Appointment(
      id: 'BK-1001',
      doctorId: '1',
      doctorName: 'Dr. Sarah Connor',
      patientName: 'John Doe',
      patientCNIC: '12345-6789012-3',
      dateTime: DateTime.now().add(const Duration(hours: 2)),
      status: AppointmentStatus.confirmed,
    ),
    Appointment(
      id: 'BK-1002',
      doctorId: '2',
      doctorName: 'Dr. James Smith',
      patientName: 'Jane Smith',
      patientCNIC: '98765-4321098-7',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      status: AppointmentStatus.pending,
    ),
  ];

  List<Doctor> get doctors => _doctors;
  List<Appointment> get appointments => _appointments;

  void addDoctor(Doctor doctor) {
    _doctors.add(doctor);
    notifyListeners();
  }

  void updateDoctor(Doctor updatedDoctor) {
    final index = _doctors.indexWhere((d) => d.id == updatedDoctor.id);
    if (index != -1) {
      _doctors[index] = updatedDoctor;
      notifyListeners();
    }
  }

  void toggleSlot(String doctorId, int slotIndex) {
    final doctor = _doctors.firstWhere((d) => d.id == doctorId);
    doctor.slots[slotIndex].isBlocked = !doctor.slots[slotIndex].isBlocked;
    notifyListeners();
  }

  List<Appointment> searchAppointments(String query) {
    return _appointments.where((a) =>
      a.id.toLowerCase().contains(query.toLowerCase()) ||
      a.patientCNIC.contains(query)
    ).toList();
  }

  int get totalDoctors => _doctors.length;
  int get appointmentsToday => _appointments.where((a) => 
    a.dateTime.day == DateTime.now().day &&
    a.dateTime.month == DateTime.now().month &&
    a.dateTime.year == DateTime.now().year
  ).length;
  int get pendingVerifications => _doctors.where((d) => !d.isVerifiedWhatsApp).length;
}
