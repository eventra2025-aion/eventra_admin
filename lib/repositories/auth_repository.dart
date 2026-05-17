// =======================================================
// auth_repository.dart
// =======================================================

import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/staff_model.dart';

class AuthRepository {
  final _supabase = Supabase.instance.client;

  Future<StaffModel?> signIn(String email, String password) async {
    try {
      // 1. Supabase Auth Sign In
      final AuthResponse res = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (res.user == null) return null;

      // 2. Fetch Staff Profile from staff_accounts table
      final data = await _supabase
          .from('staff_accounts')
          .select()
          .eq('user_uid', res.user!.id)
          .maybeSingle();

      if (data == null) {
        await signOut();
        throw Exception("Access Denied: You are not an authorized staff member.");
      }

      final staff = StaffModel.fromJson(data);

      // 3. Check if staff is active
      if (!staff.isActive) {
        await signOut();
        throw Exception("Account is deactivated. Contact Super Admin.");
      }

      return staff;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  User? get currentUser => _supabase.auth.currentUser;
}
