import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/permission_group_model.dart';

class PermissionGroupRepository {
  final _supabase = Supabase.instance.client;

  Future<List<PermissionGroupModel>> getAllGroups() async {
    try {
      final response = await _supabase
          .from('permission_groups')
          .select()
          .order('name', ascending: true);
      return (response as List).map((json) => PermissionGroupModel.fromJson(json)).toList();
    } catch (e) {
      print('Error fetching permission groups: $e');
      return [];
    }
  }

  Future<void> saveGroup(PermissionGroupModel group, List<String> permissionIds) async {
    try {
      final Map<String, dynamic> data = group.toJson();
      if (group.id.isNotEmpty) data['id'] = group.id;

      final result = await _supabase.from('permission_groups').upsert(data).select().single();
      final groupId = result['id'];

      // Sync Permissions in group
      await _supabase.from('permission_group_items').delete().eq('group_id', groupId);
      if (permissionIds.isNotEmpty) {
        final mappings = permissionIds.map((pId) => {
          'group_id': groupId,
          'permission_id': pId,
        }).toList();
        await _supabase.from('permission_group_items').insert(mappings);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<String>> getGroupPermissionIds(String groupId) async {
    final response = await _supabase
        .from('permission_group_items')
        .select('permission_id')
        .eq('group_id', groupId);
    return (response as List).map((e) => e['permission_id'].toString()).toList();
  }

  Future<void> deleteGroup(String id) async {
    await _supabase.from('permission_groups').delete().eq('id', id);
  }
}
