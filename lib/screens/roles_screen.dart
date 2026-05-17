// =======================================================
// roles_screen.dart
// IAM SYSTEM — FULL FIXED VERSION
// =======================================================

import 'package:flutter/material.dart';
import '../layout/admin_shell.dart';
import '../models/permission_model.dart';
import '../models/role_model.dart';
import '../repositories/permission_repository.dart';
import '../repositories/role_repository.dart';
import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_textfield.dart';
import '../core/routes/route_names.dart';

class RolesScreen extends StatelessWidget {
  const RolesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: RouteNames.roles,
      child: _RolesScreenContent(),
    );
  }
}

class _RolesScreenContent extends StatefulWidget {
  const _RolesScreenContent();

  @override
  State<_RolesScreenContent> createState() => _RolesScreenContentState();
}

class _RolesScreenContentState extends State<_RolesScreenContent> {
  final RoleRepository _roleRepo = RoleRepository();
  final PermissionRepository _permRepo = PermissionRepository();
  
  List<RoleModel> _roles = [];
  List<PermissionModel> _allPermissions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      setState(() => _isLoading = true);
      final roles = await _roleRepo.getAllRoles();
      final perms = await _permRepo.getAllPermissions();
      if (!mounted) return;
      setState(() {
        _roles = roles;
        _allPermissions = perms;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  void _showRoleDialog({RoleModel? role}) async {
    final nameController = TextEditingController(text: role?.name);
    final displayNameController = TextEditingController(text: role?.displayName);
    final descController = TextEditingController(text: role?.description);
    
    List<String> selectedPermIds = [];
    if (role != null) {
      selectedPermIds = await _roleRepo.getRolePermissionIds(role.id);
    }

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(role == null ? 'Create System Role' : 'Edit Role',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 600,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    label: "Internal Name", 
                    hintText: "e.g. finance_manager", 
                    controller: nameController, 
                    enabled: role == null
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: "Display Name", 
                    hintText: "e.g. Finance Manager", 
                    controller: displayNameController
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: "Description", 
                    hintText: "Role responsibilities...", 
                    controller: descController, 
                    maxLines: 2
                  ),
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Assign Permissions:", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      itemCount: _allPermissions.length,
                      itemBuilder: (context, index) {
                        final p = _allPermissions[index];
                        return CheckboxListTile(
                          title: Text(p.code, style: const TextStyle(fontSize: 14)),
                          subtitle: Text(p.description ?? '', style: const TextStyle(fontSize: 12)),
                          value: selectedPermIds.contains(p.id),
                          onChanged: (val) {
                            setDialogState(() {
                              if (val!) {
                                selectedPermIds.add(p.id);
                              } else {
                                selectedPermIds.remove(p.id);
                              }
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            SizedBox(
              width: 150,
              child: AppButton(
                text: 'Save Role',
                onPressed: () async {
                  if (nameController.text.isEmpty || displayNameController.text.isEmpty) return;
                  final model = RoleModel(
                    id: role?.id ?? '',
                    name: nameController.text.trim(),
                    displayName: displayNameController.text.trim(),
                    description: descController.text.trim(),
                  );
                  await _roleRepo.saveRole(model, selectedPermIds);
                  if (mounted) {
                    Navigator.pop(context);
                    _loadData();
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator()) 
          : Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('System Roles', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    Text('Manage job functions and their associated permissions', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                SizedBox(
                  width: 220,
                  child: AppButton(
                    text: 'Create New Role', 
                    icon: Icons.security, 
                    onPressed: () => _showRoleDialog()
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.4,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: _roles.length,
                itemBuilder: (context, index) {
                  final role = _roles[index];
                  return Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: Colors.grey.shade200),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.indigo.shade50, 
                                  borderRadius: BorderRadius.circular(8)
                                ),
                                child: const Icon(Icons.verified_user_outlined, color: Colors.indigo),
                              ),
                              if (!role.isSystem)
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, size: 18), 
                                  onPressed: () => _showRoleDialog(role: role)
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(role.displayName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(role.name, style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontFamily: 'monospace')),
                          const SizedBox(height: 12),
                          Expanded(
                            child: Text(
                              role.description ?? 'No description provided', 
                              style: const TextStyle(fontSize: 13, color: Colors.blueGrey), 
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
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
    );
  }
}
