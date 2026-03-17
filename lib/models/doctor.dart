

class TimeSlot {
  final String time;
  bool isBlocked;

  TimeSlot({required this.time, this.isBlocked = false});
}

class Doctor {
  final String id;
  final String fullName;
  final String specialty;
  final String qualification;
  final String clinicAddress;
  final double fee;
  final String email;
  final String phoneNumber;
  final String password;
  final List<TimeSlot> slots;
  final bool isVerifiedWhatsApp;

  Doctor({
    required this.id,
    required this.fullName,
    required this.specialty,
    required this.qualification,
    required this.clinicAddress,
    required this.fee,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.slots,
    this.isVerifiedWhatsApp = false,
  });
}
