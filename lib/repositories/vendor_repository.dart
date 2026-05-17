// =======================================================
// vendor_repository.dart
// =======================================================

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/vendor_model.dart';

class VendorRepository {
  final SupabaseClient _supabase =
      Supabase.instance.client;

  // =====================================================
  // GET ALL VENDORS
  // =====================================================

  Future<List<Vendor>> getAllVendors() async {
    try {
      final response = await _supabase
          .from('vendors')
          .select()
          .isFilter('deleted_at', null)
          .order(
        'created_at',
        ascending: false,
      );

      return (response as List)
          .map(
            (json) => Vendor.fromJson(json),
      )
          .toList();
    } catch (e) {
      throw Exception(
        'Failed to fetch vendors: $e',
      );
    }
  }

  // =====================================================
  // UPDATE STATUS
  // =====================================================

  Future<void> updateVendorStatus(
      String vendorId,
      String status,
      ) async {
    try {
      await _supabase
          .from('vendors')
          .update({
        'status': status,
      })
          .eq('id', vendorId);
    } catch (e) {
      throw Exception(
        'Failed to update vendor status',
      );
    }
  }

  // =====================================================
  // VERIFY VENDOR
  // =====================================================

  Future<void> verifyVendor(
      String vendorId,
      ) async {
    try {
      await _supabase
          .from('vendors')
          .update({
        'is_verified': true,
        'verification_status':
        'verified',
      })
          .eq('id', vendorId);
    } catch (e) {
      throw Exception(
        'Failed to verify vendor',
      );
    }
  }

  // =====================================================
  // DELETE VENDOR
  // =====================================================

  Future<void> deleteVendor(
      String vendorId,
      ) async {
    try {
      await _supabase
          .from('vendors')
          .update({
        'deleted_at':
        DateTime.now()
            .toIso8601String(),
      })
          .eq('id', vendorId);
    } catch (e) {
      throw Exception(
        'Failed to delete vendor',
      );
    }
  }
}