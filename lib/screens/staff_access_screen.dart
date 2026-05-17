// =======================================================
// staff_access_screen.dart
// ENTERPRISE IAM — FULL FIXED VERSION
// =======================================================

import 'package:flutter/material.dart';
import '../layout/admin_shell.dart';
import '../models/staff_model.dart';
import '../repositories/staff_repository.dart';
import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_textfield.dart';
import '../core/routes/route_names.dart';

class StaffAccessScreen extends StatelessWidget {
  const StaffAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: RouteNames.staffAccess,
      child: _StaffAccessScreenContent(),
    );
  }
}

class _StaffAccessScreenContent extends StatefulWidget {
  const _StaffAccessScreenContent();

  @override
  State<_StaffAccessScreenContent> createState() => _StaffAccessScreenContentState();
}

class _StaffAccessScreenContentState extends State<_StaffAccessScreenContent> {
  final StaffRepository _staffRepository = StaffRepository();
  List<StaffModel> _allStaff = [];
  List<StaffModel> _filteredStaff = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchStaff();
  }

  Future<void> _fetchStaff() async {
    try {
      setState(() => _isLoading = true);
      final staff = await _staffRepository.getAllStaff();
      if (!mounted) return;
      setState(() {
        _allStaff = staff;
        _filteredStaff = staff;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching staff: $e'), backgroundColor: Colors.red),
      );
    }
  }

  void _filterStaff(String query) {
    setState(() {
      final search = query.toLowerCase();
      _filteredStaff = _allStaff.where((s) {
        return s.fullName.toLowerCase().contains(search) ||
            s.email.toLowerCase().contains(search) ||
            s.primaryRole.toLowerCase().contains(search) ||
            (s.department?.name.toLowerCase().contains(search) ?? false);
      }).toList();
    });
  }

  Future<void> _toggleStatus(StaffModel staff) async {
    try {
      await _staffRepository.updateStaffStatus(staff.id, !staff.isActive);
      await _fetchStaff();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating status: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Staff Directory', 
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                    SizedBox(height: 4),
                    Text('Manage administrative access and system permissions', 
                      style: TextStyle(color: Color(0xFF6B7280), fontSize: 16)),
                  ],
                ),
                SizedBox(
                  width: 220,
                  child: AppButton(
                    text: 'New Appointment',
                    icon: Icons.person_add_alt_1,
                    onPressed: () {
                      // Navigate to onboarding flow or show dialog
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: 'Search by name, role, email...',
                      prefixIcon: Icons.search,
                      onChanged: _filterStaff,
                    ),
                  ),
                  const SizedBox(width: 16),
                  AppButton(
                    text: 'Refresh',
                    icon: Icons.refresh,
                    expanded: false,
                    outlined: true,
                    onPressed: _fetchStaff,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                clipBehavior: Clip.antiAlias,
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator(color: Color(0xFF4F46E5)))
                    : _filteredStaff.isEmpty
                        ? const Center(child: Text('No staff members found'))
                        : SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SingleChildScrollView(
                              child: DataTable(
                                headingRowColor: MaterialStateProperty.all(const Color(0xFFF9FAFB)),
                                headingRowHeight: 60,
                                dataRowHeight: 72,
                                horizontalMargin: 24,
                                columnSpacing: 40,
                                columns: const [
                                  DataColumn(label: Text('STAFF MEMBER')),
                                  DataColumn(label: Text('ROLE & LEVEL')),
                                  DataColumn(label: Text('DEPARTMENT')),
                                  DataColumn(label: Text('STATUS')),
                                  DataColumn(label: Text('STAGE')),
                                  DataColumn(label: Text('ACTIONS')),
                                ],
                                rows: _filteredStaff.map((staff) {
                                  return DataRow(
                                    cells: [
                                      DataCell(Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: const Color(0xFFEEF2FF),
                                            child: Text(staff.fullName.isNotEmpty ? staff.fullName[0].toUpperCase() : '?',
                                                style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold)),
                                          ),
                                          const SizedBox(width: 12),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(staff.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                                              Text(staff.email, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                            ],
                                          ),
                                        ],
                                      )),
                                      DataCell(Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(staff.primaryRole.toUpperCase(), 
                                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF4F46E5))),
                                          Text('Level ${staff.accessLevel}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                        ],
                                      )),
                                      DataCell(Text(staff.department?.name ?? '-')),
                                      DataCell(Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: _getStatusColor(staff.status).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(staff.status.name.toUpperCase(), 
                                          style: TextStyle(fontSize: 11, color: _getStatusColor(staff.status), fontWeight: FontWeight.bold)),
                                      )),
                                      DataCell(Text(staff.currentStage.name.replaceAll('_', ' ').toUpperCase(), 
                                        style: const TextStyle(fontSize: 11, color: Colors.blueGrey))),
                                      DataCell(Row(
                                        children: [
                                          IconButton(icon: const Icon(Icons.settings_outlined, size: 20), onPressed: () {}),
                                          Switch(
                                            value: staff.isActive,
                                            activeColor: const Color(0xFF4F46E5),
                                            onChanged: (val) => _toggleStatus(staff),
                                          ),
                                        ],
                                      )),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(EmploymentStatus status) {
    switch (status) {
      case EmploymentStatus.active: return Colors.green;
      case EmploymentStatus.pending_review: return Colors.orange;
      case EmploymentStatus.suspended: return Colors.red;
      case EmploymentStatus.draft: return Colors.grey;
      default: return Colors.blue;
    }
  }
}
