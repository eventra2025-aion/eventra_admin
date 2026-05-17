// =======================================================
// departments_screen.dart
// IAM SYSTEM - INTEGRATED WITH ADMIN SHELL
// =======================================================

import 'package:flutter/material.dart';
import '../core/routes/route_names.dart'; // Added
import '../layout/admin_shell.dart'; // Added
import '../models/department_model.dart';
import '../repositories/department_repository.dart';
import '../repositories/staff_repository.dart';
import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_textfield.dart';

class DepartmentsScreen extends StatefulWidget {
  const DepartmentsScreen({super.key});

  @override
  State<DepartmentsScreen> createState() => _DepartmentsScreenState();
}

class _DepartmentsScreenState extends State<DepartmentsScreen> {
  final DepartmentRepository _repository = DepartmentRepository();
  final StaffRepository _staffRepo = StaffRepository();

  List<DepartmentModel> _departments = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchDepartments();
  }

  Future<void> _fetchDepartments() async {
    setState(() => _isLoading = true);
    try {
      final data = await _repository.getAllDepartments();
      setState(() {
        _departments = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      // Optional: Show error snackbar
    }
  }

  void _showDialog({DepartmentModel? department}) {
    final nameController = TextEditingController(text: department?.name);
    final descController = TextEditingController(text: department?.description);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(department == null ? 'Create Department' : 'Edit Department',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                label: "Department Name",
                hintText: "e.g. Finance, Logistics",
                controller: nameController,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: "Description",
                hintText: "Brief about the department...",
                controller: descController,
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          SizedBox(
            width: 120,
            child: AppButton(
              text: 'Save',
              onPressed: () async {
                if (nameController.text.isEmpty) return;
                try {
                  final model = DepartmentModel(
                    id: department?.id ?? '',
                    name: nameController.text.trim(),
                    description: descController.text.trim(),
                  );

                  if (department == null) {
                    await _repository.createDepartment(model);
                  } else {
                    await _repository.updateDepartment(department.id, model.toJson());
                  }

                  if (mounted) {
                    Navigator.pop(context);
                    _fetchDepartments();
                  }
                } catch (e) {
                  // Handle error
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // WRAPPED IN ADMIN SHELL
    return AdminShell(
      currentRoute: RouteNames.staffAccess, // Highlights the System/Staff section
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        body: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER SECTION
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Organization Departments',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                      Text('Group staff members into functional units',
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  SizedBox(
                    width: 220,
                    child: AppButton(
                      text: 'Create Department',
                      icon: Icons.add_business,
                      onPressed: () => _showDialog(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // CONTENT SECTION
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _departments.isEmpty
                    ? const Center(child: Text("No departments found. Create one to get started."))
                    : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                  ),
                  itemCount: _departments.length,
                  itemBuilder: (context, index) {
                    final dept = _departments[index];
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Icon(Icons.groups_outlined, color: Color(0xFF4F46E5)),
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, size: 18),
                                  onPressed: () => _showDialog(department: dept),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(dept.name,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(dept.description ?? 'No description',
                                style: const TextStyle(fontSize: 13, color: Colors.grey),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}