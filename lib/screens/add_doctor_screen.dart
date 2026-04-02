import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/doctor.dart';
import '../services/mock_data_service.dart';
import '../theme/app_theme.dart';

class AddDoctorScreen extends StatefulWidget {
  final Doctor? doctor;
  const AddDoctorScreen({super.key, this.doctor});

  @override
  State<AddDoctorScreen> createState() => _AddDoctorScreenState();
}

class _AddDoctorScreenState extends State<AddDoctorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _qualController = TextEditingController();
  final _feeController = TextEditingController();
  String _selectedSpecialty = '';
  String _selectedHospital = '';
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final categoryNames = context.read<MockDataService>().categoryNames;
    final hospitalNames = context.read<MockDataService>().hospitalNames;
    if (widget.doctor != null) {
      _nameController.text = widget.doctor!.fullName;
      _emailController.text = widget.doctor!.email;
      _phoneController.text = widget.doctor!.phoneNumber;
      _passwordController.text = widget.doctor!.password;
      _qualController.text = widget.doctor!.qualification;
      _feeController.text = widget.doctor!.fee.toInt().toString();
      _selectedSpecialty = widget.doctor!.specialty;
      _selectedHospital = widget.doctor!.hospitalName;
    } else {
      if (categoryNames.isNotEmpty) {
        _selectedSpecialty = categoryNames.first;
      } else {
        _selectedSpecialty = 'General Physician';
      }
      if (hospitalNames.isNotEmpty) {
        _selectedHospital = hospitalNames.first;
      } else {
        _selectedHospital = 'Unknown Hospital';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          widget.doctor == null ? 'Add New Doctor' : 'Edit Doctor Details',
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
          ),
        ),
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
                          child: const Icon(
                            Icons.medical_information_rounded,
                            color: AppTheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.doctor == null
                                  ? 'Professional Profile'
                                  : 'Edit Profile Info',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            Text(
                              widget.doctor == null
                                  ? 'Register new doctor credentials'
                                  : 'Update doctor information',
                              style: const TextStyle(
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
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                      decoration: _buildInputDecoration(
                        'Enter full name',
                        Icons.person_outline,
                      ),
                      validator: (v) => v!.isEmpty ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Specialty'),
                    Consumer<MockDataService>(
                      builder: (context, mockData, child) {
                        final categoryNames = mockData.categoryNames;
                        if (!categoryNames.contains(_selectedSpecialty)) {
                          _selectedSpecialty = categoryNames.isNotEmpty
                              ? categoryNames.first
                              : 'General Physician';
                        }

                        return DropdownButtonFormField<String>(
                          value: categoryNames.contains(_selectedSpecialty)
                              ? _selectedSpecialty
                              : null,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: AppTheme.textDark,
                          ),
                          decoration: _buildInputDecoration(
                            'Select specialty',
                            Icons.medical_services_outlined,
                          ),
                          items: categoryNames
                              .map(
                                (s) => DropdownMenuItem(value: s, child: Text(s)),
                              )
                              .toList(),
                          onChanged: (v) => setState(() => _selectedSpecialty = v!),
                          validator: (v) =>
                              v == null ? 'Specialty is required' : null,
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Qualifications'),
                    TextFormField(
                      controller: _qualController,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                      decoration: _buildInputDecoration(
                        'e.g. MBBS, MD',
                        Icons.school_outlined,
                      ),
                      validator: (v) =>
                          v!.isEmpty ? 'Qualifications are required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Hospital'),
                    Consumer<MockDataService>(
                      builder: (context, mockData, child) {
                        final hospitalNames = mockData.hospitalNames;
                        if (!hospitalNames.contains(_selectedHospital)) {
                          _selectedHospital = hospitalNames.isNotEmpty
                              ? hospitalNames.first
                              : 'Unknown Hospital';
                        }

                        return DropdownButtonFormField<String>(
                          value: hospitalNames.contains(_selectedHospital)
                              ? _selectedHospital
                              : null,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: AppTheme.textDark,
                          ),
                          decoration: _buildInputDecoration(
                            'Select hospital',
                            Icons.local_hospital_outlined,
                          ),
                          items: hospitalNames
                              .map(
                                (h) => DropdownMenuItem(value: h, child: Text(h)),
                              )
                              .toList(),
                          onChanged: (v) => setState(() => _selectedHospital = v!),
                          validator: (v) =>
                              v == null ? 'Hospital is required' : null,
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Consultation Fee (PKR)'),
                    TextFormField(
                      controller: _feeController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: _buildInputDecoration(
                        'Enter fee amount',
                        Icons.payments_outlined,
                      ),
                      validator: (v) => v!.isEmpty ? 'Fee is required' : null,
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.vpn_key_rounded,
                            color: AppTheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Login Credentials',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            Text(
                              'Set credentials for User App access',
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
                    const SizedBox(height: 24),
                    _buildFieldTitle('Email Address'),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                      decoration: _buildInputDecoration(
                        'Enter email address',
                        Icons.email_outlined,
                      ),
                      validator: (v) => v!.isEmpty ? 'Email is required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Phone Number'),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                      decoration: _buildInputDecoration(
                        'Enter phone number',
                        Icons.phone_outlined,
                      ),
                      validator: (v) =>
                          v!.isEmpty ? 'Phone number is required' : null,
                    ),
                    const SizedBox(height: 20),
                    _buildFieldTitle('Set Password'),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                      decoration:
                          _buildInputDecoration(
                            'Enter login password',
                            Icons.lock_outline_rounded,
                          ).copyWith(
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 20,
                                color: AppTheme.primary.withOpacity(0.6),
                              ),
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                            ),
                          ),
                      validator: (v) => v!.length < 6
                          ? 'Password must be at least 6 characters'
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            setState(() => _isLoading = true);
                            try {
                              final updatedDoctor = Doctor(
                                id: widget.doctor?.id ??
                                    DateTime.now().millisecondsSinceEpoch.toString(),
                                userId: widget.doctor?.userId ?? 0,
                                fullName: _nameController.text,
                                specialty: _selectedSpecialty,
                                qualification: _qualController.text,
                                hospitalId: widget.doctor?.hospitalId,
                                hospitalName: _selectedHospital,
                                fee: double.parse(_feeController.text),
                                email: _emailController.text,
                                phoneNumber: _phoneController.text,
                                password: _passwordController.text,
                                isVerifiedWhatsApp:
                                    widget.doctor?.isVerifiedWhatsApp ?? true,
                                slots: widget.doctor?.slots ??
                                    [
                                      TimeSlot(time: '09:00 AM'),
                                      TimeSlot(time: '10:00 AM'),
                                      TimeSlot(time: '11:00 AM'),
                                    ],
                              );

                              String? error;
                              if (widget.doctor == null) {
                                error = await context
                                    .read<MockDataService>()
                                    .addDoctor(updatedDoctor);
                              } else {
                                error = await context
                                    .read<MockDataService>()
                                    .updateDoctor(updatedDoctor);
                              }

                              if (mounted) {
                                setState(() => _isLoading = false);
                                if (error == null) {
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        widget.doctor == null
                                            ? 'Doctor registered successfully!'
                                            : 'Doctor updated successfully!',
                                      ),
                                      backgroundColor: AppTheme.successColor,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(error),
                                      backgroundColor: AppTheme.errorColor,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  );
                                }
                              }
                            } catch (e) {
                              if (mounted) {
                                setState(() => _isLoading = false);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('An unexpected error occurred: $e'),
                                    backgroundColor: AppTheme.errorColor,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                );
                              }
                            }
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 8,
                    shadowColor: AppTheme.primary.withOpacity(0.4),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        widget.doctor == null
                            ? Icons.how_to_reg_rounded
                            : Icons.save_rounded,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 12),
                      _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              widget.doctor == null
                                  ? 'Confirm Registration'
                                  : 'Save Changes',
                              style: const TextStyle(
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
      prefixIcon: Icon(
        icon,
        size: 20,
        color: AppTheme.primary.withOpacity(0.6),
      ),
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
