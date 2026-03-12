

enum AppointmentStatus { pending, confirmed, cancelled, completed }

class Appointment {
  final String id;
  final String doctorId;
  final String doctorName;
  final String patientName;
  final String patientCNIC;
  final DateTime dateTime;
  final AppointmentStatus status;

  Appointment({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.patientCNIC,
    required this.dateTime,
    this.status = AppointmentStatus.pending,
  });
}
