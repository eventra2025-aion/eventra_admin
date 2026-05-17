import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/access_log_model.dart';

class AccessLogRepository {
  final _supabase = Supabase.instance.client;

  Future<List<AccessLogModel>> getLogs({int limit = 100}) async {
    try {
      final response = await _supabase
          .from('access_logs')
          .select('*, staff_accounts(full_name)')
          .order('created_at', ascending: false)
          .limit(limit);
      
      return (response as List).map((json) => AccessLogModel.fromJson(json)).toList();
    } catch (e) {
      print('Error fetching access logs: $e');
      return [];
    }
  }

  Future<void> logAction({
    required String action,
    required String resource,
    String? resourceId,
    Map<String, dynamic>? oldData,
    Map<String, dynamic>? newData,
  }) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      // Find staff ID for this user
      final staff = await _supabase
          .from('staff_accounts')
          .select('id')
          .eq('user_uid', user.id)
          .maybeSingle();

      if (staff == null) return;

      await _supabase.from('access_logs').insert({
        'staff_id': staff['id'],
        'action': action,
        'resource': resource,
        'resource_id': resourceId,
        'old_data': oldData,
        'new_data': newData,
      });
    } catch (e) {
      print('Error logging action: $e');
    }
  }
}
