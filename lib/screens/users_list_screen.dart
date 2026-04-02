import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/mock_data_service.dart';
import '../theme/app_theme.dart';

class UsersListScreen extends StatefulWidget {
  const UsersListScreen({super.key});

  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // For now, let's keep fetching from API but UI matches doctor_management
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: context.read<MockDataService>().getUsers(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  final users = snapshot.data ?? [];
                  if (users.isEmpty) {
                    return const Center(
                      child: Text('No users found', 
                        style: TextStyle(color: AppTheme.textMedium, fontFamily: 'Poppins'))
                    );
                  }

                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final user = users[index];
                      final isBlocked = user['isBlocked'] ?? false;
                      final role = user['role'] ?? 'patient';
                      final id = user['id'];

                      return Container(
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
                                      color: _getRoleColor(role).withOpacity(0.2),
                                      width: 2),
                                ),
                                child: CircleAvatar(
                                  radius: 28,
                                  backgroundColor: isBlocked
                                      ? Colors.grey.withOpacity(0.2)
                                      : _getRoleColor(role).withOpacity(0.1),
                                  child: Icon(
                                    _getRoleIcon(role),
                                    color: isBlocked ? Colors.grey : _getRoleColor(role),
                                    size: 24,
                                  ),
                                ),
                              ),
                              if (isBlocked)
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
                                user['name'] ?? 'Unknown',
                                style: TextStyle(
                                  color: isBlocked ? AppTheme.textMedium : AppTheme.textDark,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Poppins',
                                  decoration: isBlocked ? TextDecoration.lineThrough : null,
                                ),
                              ),
                              const SizedBox(width: 8),
                              // _RoleBadge(role: role),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                user['email'] ?? '',
                                style: const TextStyle(
                                  color: AppTheme.textMedium,
                                  fontSize: 12,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                user['phone'] ?? 'No phone',
                                style: const TextStyle(
                                  color: AppTheme.textLight,
                                  fontSize: 11,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (role != 'admin') ...[
                                IconButton(
                                  onPressed: () => _showDeleteConfirm(context, user),
                                  icon: const Icon(Icons.delete_outline_rounded,
                                      color: Colors.redAccent, size: 22),
                                  tooltip: 'Delete User',
                                ),
                                IconButton(
                                  onPressed: () async {
                                    final error = await context
                                        .read<MockDataService>()
                                        .toggleUserBlock(id, isBlocked);
                                    if (error != null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text(error), backgroundColor: Colors.red),
                                      );
                                    } else {
                                      setState(() {}); // Refresh list
                                    }
                                  },
                                  icon: Icon(
                                      isBlocked ? Icons.block_flipped : Icons.block,
                                      color: isBlocked ? Colors.red : AppTheme.textLight,
                                      size: 22),
                                  tooltip: isBlocked ? 'Unblock' : 'Block',
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return Colors.red;
      case 'doctor':
        return AppTheme.primary;
      default:
        return Colors.green;
    }
  }

  IconData _getRoleIcon(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return Icons.admin_panel_settings;
      case 'doctor':
        return Icons.medical_services_outlined;
      default:
        return Icons.person_outline;
    }
  }

  void _showDeleteConfirm(BuildContext context, Map<String, dynamic> user) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete User',
            style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: AppTheme.textDark)),
        content: Text('Are you sure you want to delete ${user['name']}? This will also remove any linked doctor profile and appointments.',
            style: const TextStyle(fontFamily: 'Poppins', color: AppTheme.textMedium)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL', style: TextStyle(fontFamily: 'Poppins', color: AppTheme.textMedium)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final error = await context.read<MockDataService>().deleteUser(user['id']);
              if (error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(error), backgroundColor: Colors.red),
                );
              } else {
                setState(() {}); // Refresh list
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('User deleted successfully'), backgroundColor: AppTheme.successColor),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('DELETE', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    Color color = Colors.green;
    String label = role.toUpperCase();
    
    if (role == 'admin') color = Colors.red;
    if (role == 'doctor') color = AppTheme.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.bold,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}
