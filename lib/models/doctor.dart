

class TimeSlot {
  final String time;
  bool isBlocked;

  TimeSlot({required this.time, this.isBlocked = false});
}

class Doctor {
  final String id; // doctor id
  final int userId;
  final String fullName;
  final String specialty;
  final String qualification;
  final int? hospitalId;
  final String hospitalName;
  final double fee;
  final String email;
  final String phoneNumber;
  final String password;
  final List<TimeSlot> slots;
  final bool isVerifiedWhatsApp;
  final bool isBlocked;

  Doctor({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.specialty,
    required this.qualification,
    this.hospitalId,
    required this.hospitalName,
    required this.fee,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.slots,
    this.isVerifiedWhatsApp = false,
    this.isBlocked = false,
  });
}
