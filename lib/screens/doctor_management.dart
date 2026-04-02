import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../services/mock_data_service.dart';
import '../theme/app_theme.dart';
import '../models/doctor.dart';
import 'add_doctor_screen.dart';

class DoctorManagement extends StatelessWidget {
  const DoctorManagement({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.watch<MockDataService>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: data.doctors.length,
                itemBuilder: (context, index) {
                  final doctor = data.doctors[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddDoctorScreen(doctor: doctor),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: AppTheme.cardShadow,
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: AppTheme.primary.withOpacity(0.2),
                                    width: 2),
                              ),
                              child: CircleAvatar(
                                radius: 28,
                                backgroundColor: doctor.isBlocked
                                    ? Colors.grey.withOpacity(0.2)
                                    : AppTheme.primary.withOpacity(0.1),
                                child: Text(
                                  doctor.fullName.split(' ').last[0],
                                  style: TextStyle(
                                    color: doctor.isBlocked
                                        ? Colors.grey
                                        : AppTheme.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ),
                            ),
                            if (doctor.isBlocked)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.block,
                                      size: 12, color: Colors.white),
                                ),
                              ),
                          ],
                        ),
                        title: Row(
                          children: [
                            Text(
                              doctor.fullName,
                              style: TextStyle(
                                color: doctor.isBlocked
                                    ? AppTheme.textMedium
                                    : AppTheme.textDark,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                decoration: doctor.isBlocked
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            if (doctor.isBlocked) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'BLOCKED',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  doctor.specialty,
                                  style: TextStyle(
                                    color: doctor.isBlocked
                                        ? AppTheme.textLight
                                        : AppTheme.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.email_outlined,
                                    color: AppTheme.textLight, size: 12),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    doctor.email,
                                    style: const TextStyle(
                                      color: AppTheme.textMedium,
                                      fontSize: 11,
                                      fontFamily: 'Poppins',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () =>
                                  _showDeleteConfirm(context, doctor),
                              icon: const Icon(Icons.delete_outline_rounded,
                                  color: Colors.redAccent, size: 20),
                              tooltip: 'Delete Doctor',
                            ),
                            IconButton(
                              onPressed: () => context
                                  .read<MockDataService>()
                                  .toggleDoctorBlock(doctor),
                              icon: Icon(
                                  doctor.isBlocked
                                      ? Icons.block_flipped
                                      : Icons.block,
                                  color: doctor.isBlocked
                                      ? Colors.red
                                      : AppTheme.textLight,
                                  size: 20),
                              tooltip:
                                  doctor.isBlocked ? 'Unblock' : 'Block',
                            ),
                            IconButton(
                              onPressed: () {
                                final credentials =
                                    "*Doctor Login Credentials*\n"
                                    "Email: ${doctor.email}\n"
                                    "Phone: ${doctor.phoneNumber}\n"
                                    "Password: ${doctor.password}\n"
                                    "App: Doctor Booking App";
                                Clipboard.setData(
                                    ClipboardData(text: credentials));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Credentials for ${doctor.fullName} copied!'),
                                    backgroundColor: AppTheme.primary,
                                    behavior: SnackBarBehavior.floating,
                                    duration: const Duration(seconds: 2),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.copy_rounded,
                                  color: AppTheme.primary, size: 20),
                              tooltip: 'Copy Credentials',
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddDoctorScreen()),
          );
        },
        label: const Text('Add Doctor',
            style:
                TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, Doctor doctor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete Doctor',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark)),
        content: Text(
            'Are you sure you want to delete ${doctor.fullName}? This action cannot be undone.',
            style: const TextStyle(fontFamily: 'Poppins', color: AppTheme.textMedium)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL',
                style: TextStyle(
                    fontFamily: 'Poppins', color: AppTheme.textMedium)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final error = await context
                  .read<MockDataService>()
                  .deleteDoctor(doctor.id);
              if (error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(error), backgroundColor: Colors.red),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Doctor deleted successfully'),
                      backgroundColor: AppTheme.successColor),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('DELETE',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
