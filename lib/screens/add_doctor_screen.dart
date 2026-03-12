import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/doctor.dart';
import '../services/mock_data_service.dart';
import '../theme/app_theme.dart';

class AddDoctorScreen extends StatefulWidget {
  const AddDoctorScreen({super.key});

  @override
  State<AddDoctorScreen> createState() => _AddDoctorScreenState();
}

class _AddDoctorScreenState extends State<AddDoctorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _qualController = TextEditingController();
  final _addressController = TextEditingController();
  final _feeController = TextEditingController();
  String _selectedSpecialty = 'Cardiology';

  final List<String> _specialties = [
    'Cardiology',
    'Dermatology',
    'Neurology',
    'Pediatrics',
    'Orthopedics',
    'General Physician'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Add New Doctor', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: AppTheme.cardShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.medical_information_rounded, color: AppTheme.primary, size: 28),
                        ),
                        const SizedBox(width: 16),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Professional Profile',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            Text(
                              'Register new doctor credentials',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.textMedium,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    _buildFieldTitle('Full Name'),
                    TextFormField(
                      controller: _nameController,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
                      decoration: _buildInputDecoration('Enter full name', Icons.person_outline),
                      validator: (v) => v!.isEmpty ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Specialty'),
                    DropdownButtonFormField<String>(
                      value: _selectedSpecialty,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, color: AppTheme.textDark),
                      decoration: _buildInputDecoration('Select specialty', Icons.medical_services_outlined),
                      items: _specialties.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (v) => setState(() => _selectedSpecialty = v!),
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Qualifications'),
                    TextFormField(
                      controller: _qualController,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
                      decoration: _buildInputDecoration('e.g. MBBS, MD', Icons.school_outlined),
                      validator: (v) => v!.isEmpty ? 'Qualifications are required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Clinic Address'),
                    TextFormField(
                      controller: _addressController,
                      maxLines: 2,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
                      decoration: _buildInputDecoration('Enter full address', Icons.location_on_outlined),
                      validator: (v) => v!.isEmpty ? 'Address is required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Consultation Fee (PKR)'),
                    TextFormField(
                      controller: _feeController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.bold),
                      decoration: _buildInputDecoration('Enter fee amount', Icons.payments_outlined),
                      validator: (v) => v!.isEmpty ? 'Fee is required' : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final newDoctor = Doctor(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        fullName: _nameController.text,
                        specialty: _selectedSpecialty,
                        qualification: _qualController.text,
                        clinicAddress: _addressController.text,
                        fee: double.parse(_feeController.text),
                        isVerifiedWhatsApp: true,
                        slots: [
                          TimeSlot(time: '09:00 AM'),
                          TimeSlot(time: '10:00 AM'),
                          TimeSlot(time: '11:00 AM'),
                        ],
                      );
                      context.read<MockDataService>().addDoctor(newDoctor);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Doctor registered successfully!'),
                          backgroundColor: AppTheme.successColor,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 8,
                    shadowColor: AppTheme.primary.withOpacity(0.4),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.how_to_reg_rounded, color: Colors.white),
                      SizedBox(width: 12),
                      Text(
                        'Confirm Registration',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'Admin will verify details via WhatsApp',
                  style: TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 12,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textDark,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, size: 20, color: AppTheme.primary.withOpacity(0.6)),
      filled: true,
      fillColor: AppTheme.background.withOpacity(0.5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppTheme.primary, width: 2),
      ),
    );
  }
}
