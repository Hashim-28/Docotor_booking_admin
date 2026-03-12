import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/mock_data_service.dart';
import '../theme/app_theme.dart';

class SlotManager extends StatefulWidget {
  const SlotManager({super.key});

  @override
  State<SlotManager> createState() => _SlotManagerState();
}

class _SlotManagerState extends State<SlotManager> {
  String? _selectedDoctorId;

  @override
  Widget build(BuildContext context) {
    final data = context.watch<MockDataService>();
    final doctors = data.doctors;
    final selectedDoctor = _selectedDoctorId != null 
        ? doctors.firstWhere((d) => d.id == _selectedDoctorId) 
        : null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(24),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.person_search_rounded, color: AppTheme.primary, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Select Doctor',
                      style: TextStyle(
                        color: AppTheme.textDark,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedDoctorId,
                  style: const TextStyle(fontFamily: 'Poppins', color: AppTheme.textDark, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Choose a doctor to manage slots',
                    filled: true,
                    fillColor: AppTheme.background.withOpacity(0.5),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                  dropdownColor: AppTheme.surface,
                  items: doctors.map((d) => DropdownMenuItem(value: d.id, child: Text(d.fullName))).toList(),
                  onChanged: (v) => setState(() => _selectedDoctorId = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (selectedDoctor != null)
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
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
                        const Icon(Icons.calendar_month_rounded, color: AppTheme.primary, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Manage Slots for ${selectedDoctor.fullName}',
                            style: const TextStyle(
                              color: AppTheme.textDark,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap a slot to block or unblock it for patients.',
                      style: TextStyle(color: AppTheme.textLight, fontSize: 12, fontFamily: 'Poppins'),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 2.2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: selectedDoctor.slots.length,
                        itemBuilder: (context, index) {
                          final slot = selectedDoctor.slots[index];
                          final isBlocked = slot.isBlocked;
                          return InkWell(
                            onTap: () => data.toggleSlot(selectedDoctor.id, index),
                            borderRadius: BorderRadius.circular(12),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: isBlocked ? AppTheme.errorColor.withOpacity(0.05) : AppTheme.primary.withOpacity(0.05),
                                border: Border.all(
                                  color: isBlocked ? AppTheme.errorColor : AppTheme.primary,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                slot.time,
                                style: TextStyle(
                                  color: isBlocked ? AppTheme.errorColor : AppTheme.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildLegend(AppTheme.primary, 'Available'),
                        const SizedBox(width: 20),
                        _buildLegend(AppTheme.errorColor, 'Blocked'),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.touch_app_rounded, size: 64, color: AppTheme.textLight.withOpacity(0.3)),
                    const SizedBox(height: 16),
                    const Text(
                      'Select a doctor to begin',
                      style: TextStyle(color: AppTheme.textMedium, fontFamily: 'Poppins', fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(color: AppTheme.textMedium, fontSize: 12, fontFamily: 'Poppins'),
        ),
      ],
    );
  }
}
