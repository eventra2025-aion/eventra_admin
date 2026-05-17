// =======================================================
// role_repository.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/role_model.dart';

class RoleRepository {
  final _supabase = Supabase.instance.client;

  // 1. Fetch all roles with their permissions
  Future<List<RoleModel>> getAllRoles() async {
    try {
      final response = await _supabase
          .from('roles')
          .select('*, role_permissions(*, permissions(*))')
          .order('display_name', ascending: true);

      return (response as List).map((json) => RoleModel.fromJson(json)).toList();
    } catch (e) {
      print("Error fetching roles: $e");
      return [];
    }
  }

  // 2. Save or Update a role and its permission mappings
  Future<void> saveRole(RoleModel role, List<String> permissionIds) async {
    try {
      // Step A: Upsert Role
      final Map<String, dynamic> roleData = role.toJson();
      if (role.id.isNotEmpty) {
        roleData['id'] = role.id;
      }

      final result = await _supabase.from('roles').upsert(roleData).select().single();
      final roleId = result['id'];

      // Step B: Sync Permission Mappings
      // 1. Delete old mappings
      await _supabase.from('role_permissions').delete().eq('role_id', roleId);
      
      // 2. Insert new mappings
      if (permissionIds.isNotEmpty) {
        final mappings = permissionIds.map((pId) => {
          'role_id': roleId,
          'permission_id': pId,
        }).toList();
        await _supabase.from('role_permissions').insert(mappings);
      }
    } catch (e) {
      print('Error saving role: $e');
      rethrow;
    }
  }

  // 3. Get Permission IDs for a specific role
  Future<List<String>> getRolePermissionIds(String roleId) async {
    try {
      final response = await _supabase
          .from('role_permissions')
          .select('permission_id')
          .eq('role_id', roleId);
      
      return (response as List).map((e) => e['permission_id'].toString()).toList();
    } catch (e) {
      print('Error fetching role permission IDs: $e');
      return [];
    }
  }

  // 4. Delete a role
  Future<void> deleteRole(String id) async {
    try {
      await _supabase.from('roles').delete().eq('id', id);
    } catch (e) {
      print('Error deleting role: $e');
      rethrow;
    }
  }
}
