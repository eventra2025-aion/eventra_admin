import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/category_model.dart';

class CategoryRepository {
  final _supabase = Supabase.instance.client;

  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final response = await _supabase
          .from('categories')
          .select()
          .order('display_order', ascending: true);

      return (response as List).map((json) => CategoryModel.fromJson(json)).toList();
    } catch (e) {
      print("Error fetching categories: $e");
      return [];
    }
  }

  Future<void> addCategory(CategoryModel category) async {
    await _supabase.from('categories').insert(category.toJson());
  }

  Future<void> updateCategory(String id, Map<String, dynamic> updates) async {
    await _supabase.from('categories').update(updates).eq('id', id);
  }

  Future<void> deleteCategory(String id) async {
    await _supabase.from('categories').delete().eq('id', id);
  }
}