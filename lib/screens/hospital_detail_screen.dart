import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class HospitalDetailScreen extends StatefulWidget {
  final int hospitalId;
  const HospitalDetailScreen({super.key, required this.hospitalId});

  @override
  State<HospitalDetailScreen> createState() => _HospitalDetailScreenState();
}

class _HospitalDetailScreenState extends State<HospitalDetailScreen> {
  final ApiService _apiService = ApiService();
  bool _isLoading = true;
  Map<String, dynamic>? _hospital;

  @override
  void initState() {
    super.initState();
    _fetchHospital();
  }

  Future<void> _fetchHospital() async {
    final data = await _apiService.getHospitalById(widget.hospitalId);
    if (mounted) {
      setState(() {
        _hospital = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text(
          'Hospital Details',
          style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppTheme.primary))
          : _hospital == null || _hospital!.isEmpty
              ? const Center(child: Text('Hospital not found'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hospital Info Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppTheme.cardShadow,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _hospital!['name'] ?? '',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 16, color: AppTheme.textMedium),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _hospital!['address'] ?? 'No address provided',
                                    style: const TextStyle(color: AppTheme.textMedium),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.phone_outlined, size: 16, color: AppTheme.textMedium),
                                const SizedBox(width: 8),
                                Text(
                                  _hospital!['phone'] ?? 'No phone provided',
                                  style: const TextStyle(color: AppTheme.textMedium),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Assigned Doctors',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textDark,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...(_hospital!['doctors'] as List? ?? []).map((doc) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppTheme.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.person_outline, color: AppTheme.primary),
                            ),
                            title: Text(
                              doc['user']?['name'] ?? 'Unknown Doctor',
                              style: const TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
                            ),
                            subtitle: Text(
                              doc['category']?['name'] ?? 'General',
                              style: const TextStyle(color: AppTheme.textMedium, fontSize: 13),
                            ),
                            trailing: Text(
                              'Rs ${doc['fee'] ?? 0}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                      if ((_hospital!['doctors'] as List? ?? []).isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(32.0),
                          child: Center(
                            child: Text(
                              'No doctors assigned to this hospital yet.',
                              style: TextStyle(color: AppTheme.textLight),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
    );
  }
}
