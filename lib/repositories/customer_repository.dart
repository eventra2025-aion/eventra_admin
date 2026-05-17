import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/customer_model.dart';

class CustomerRepository {
  final SupabaseClient supabase = Supabase.instance.client;

  Future<List<CustomerModel>> getCustomers() async {
    try {
      // 1. Fetch all Staff User UIDs to exclude them
      final staffResponse = await supabase
          .from('staff_accounts')
          .select('user_uid');

      List<String> staffUids = (staffResponse as List)
          .map((s) => s['user_uid'] as String)
          .toList();

      // 2. Fetch Customers excluding Staff UIDs
      var query = supabase.from('customers').select('''
          id,
          user_uid,
          customer_type,
          loyalty_level,
          wallet_balance,
          reward_points,
          total_bookings,
          total_spent,
          is_premium,
          is_blacklisted,
          user:users!customers_user_uid_fkey (
            full_name,
            email,
            phone,
            status
          )
        ''');

      // Only apply filter if there are staff members to exclude
      if (staffUids.isNotEmpty) {
        query = query.not('user_uid', 'in', staffUids);
      }

      final response = await query.order('created_at', ascending: false);

      return (response as List)
          .map<CustomerModel>((json) => CustomerModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to load customers: $e');
    }
  }
}