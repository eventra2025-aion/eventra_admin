import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/function_model.dart';

class FunctionRepository {
  final SupabaseClient _supabase =
      Supabase.instance.client;

  // =====================================================
  // FETCH ALL FUNCTIONS
  // =====================================================

  Future<List<FunctionModel>>
  fetchFunctions() async {
    try {
      final response = await _supabase
          .from('functions')
          .select()
          .order(
        'display_order',
        ascending: true,
      );

      return (response as List)
          .map(
            (e) => FunctionModel.fromJson(e),
      )
          .toList();
    } catch (e, stack) {
      print('FETCH FUNCTIONS ERROR: $e');
      print(stack);

      throw Exception(
        'Failed to fetch functions',
      );
    }
  }

  // =====================================================
  // SAVE FUNCTION
  // =====================================================

  Future<void> saveFunction(
      FunctionModel model,
      List<String> linkedCategoryIds,
      ) async {
    try {
      final data = model.toJson();

      dynamic response;

      // ===============================================
      // CREATE
      // ===============================================

      if (model.id.isEmpty) {
        response = await _supabase
            .from('functions')
            .insert(data)
            .select()
            .single();
      }

      // ===============================================
      // UPDATE
      // ===============================================

      else {
        response = await _supabase
            .from('functions')
            .update(data)
            .eq('id', model.id)
            .select()
            .single();
      }

      final String functionId =
      response['id'].toString();

      // ===============================================
      // DELETE OLD LINKS
      // ===============================================

      await _supabase
          .from('function_services')
          .delete()
          .eq('function_id', functionId);

      // ===============================================
      // INSERT NEW LINKS
      // ===============================================

      if (linkedCategoryIds.isNotEmpty) {
        final List<Map<String, dynamic>> links =
        linkedCategoryIds.map((catId) {
          return {
            'function_id': functionId,
            'category_id': catId,
            'is_required': true,
            'recommended': true,
          };
        }).toList();

        await _supabase
            .from('function_services')
            .insert(links);
      }
    } catch (e, stack) {
      print('SAVE FUNCTION ERROR: $e');
      print(stack);

      throw Exception(
        'Failed to save function: $e',
      );
    }
  }

  // =====================================================
  // UPDATE STATUS
  // =====================================================

  Future<void> updateFunctionStatus(
      String id,
      bool isActive,
      ) async {
    try {
      await _supabase
          .from('functions')
          .update({
        'is_active': isActive,
      })
          .eq('id', id);
    } catch (e, stack) {
      print('UPDATE STATUS ERROR: $e');
      print(stack);

      throw Exception(
        'Failed to update status',
      );
    }
  }

  // =====================================================
  // GET LINKED CATEGORY IDS
  // =====================================================

  Future<List<String>>
  getLinkedCategoryIds(
      String functionId,
      ) async {
    try {
      final response = await _supabase
          .from('function_services')
          .select('category_id')
          .eq('function_id', functionId);

      return (response as List)
          .map(
            (e) =>
            e['category_id'].toString(),
      )
          .toList();
    } catch (e, stack) {
      print(
        'GET LINKED CATEGORIES ERROR: $e',
      );
      print(stack);

      throw Exception(
        'Failed to fetch linked categories',
      );
    }
  }

  // =====================================================
  // DELETE FUNCTION
  // =====================================================

  Future<void> deleteFunction(
      String id,
      ) async {
    try {
      await _supabase
          .from('functions')
          .delete()
          .eq('id', id);
    } catch (e, stack) {
      print('DELETE FUNCTION ERROR: $e');
      print(stack);

      throw Exception(
        'Failed to delete function',
      );
    }
  }
}