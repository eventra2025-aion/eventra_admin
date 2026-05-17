// =======================================================
// department_repository.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/department_model.dart';

class DepartmentRepository {
  final _supabase = Supabase.instance.client;

  // 1. Fetch all departments
  Future<List<DepartmentModel>> getAllDepartments() async {
    try {
      final response = await _supabase
          .from('departments')
          .select()
          .order('name', ascending: true);

      return (response as List)
          .map((json) => DepartmentModel.fromJson(json))
          .toList();
    } catch (e) {
      print('Error fetching departments: $e');
      return [];
    }
  }

  // 2. Create a new department
  Future<void> createDepartment(DepartmentModel department) async {
    try {
      await _supabase.from('departments').insert(department.toJson());
    } catch (e) {
      print('Error creating department: $e');
      rethrow;
    }
  }

  // 3. Update department details
  Future<void> updateDepartment(String id, Map<String, dynamic> updates) async {
    try {
      await _supabase
          .from('departments')
          .update(updates)
          .eq('id', id);
    } catch (e) {
      print('Error updating department: $e');
      rethrow;
    }
  }

  // 4. Delete department
  Future<void> deleteDepartment(String id) async {
    try {
      await _supabase.from('departments').delete().eq('id', id);
    } catch (e) {
      print('Error deleting department: $e');
      rethrow;
    }
  }
}
