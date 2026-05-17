// =======================================================
// permission_repository.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/permission_model.dart';

class PermissionRepository {
  final _supabase = Supabase.instance.client;

  Future<List<PermissionModel>> getAllPermissions() async {
    try {
      final response = await _supabase
          .from('permissions')
          .select()
          .order('resource', ascending: true);

      return (response as List).map((json) => PermissionModel.fromJson(json)).toList();
    } catch (e) {
      print('Error fetching permissions: $e');
      return [];
    }
  }

  Future<void> createPermission(PermissionModel permission) async {
    try {
      await _supabase.from('permissions').insert(permission.toJson());
    } catch (e) {
      print('Error creating permission: $e');
      rethrow;
    }
  }

  Future<void> updatePermission(String id, Map<String, dynamic> updates) async {
    try {
      await _supabase.from('permissions').update(updates).eq('id', id);
    } catch (e) {
      print('Error updating permission: $e');
      rethrow;
    }
  }

  Future<void> deletePermission(String id) async {
    try {
      await _supabase.from('permissions').delete().eq('id', id);
    } catch (e) {
      print('Error deleting permission: $e');
      rethrow;
    }
  }

  // Get all permissions for a specific role
  Future<List<String>> getPermissionsByRole(String roleId) async {
    try {
      final response = await _supabase
          .from('role_permissions')
          .select('permissions(code)')
          .eq('role_id', roleId);

      return (response as List).map((row) => row['permissions']['code'] as String).toList();
    } catch (e) {
      print('Error fetching role permissions: $e');
      return [];
    }
  }
}
