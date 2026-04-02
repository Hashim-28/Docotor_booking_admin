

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

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      doctorId: json['doctorId'],
      doctorName: json['doctorName'],
      patientName: json['patientName'],
      patientCNIC: json['patientCNIC'],
      dateTime: DateTime.parse(json['dateTime']),
      status: AppointmentStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => AppointmentStatus.pending,
      ),
    );
  }
}
