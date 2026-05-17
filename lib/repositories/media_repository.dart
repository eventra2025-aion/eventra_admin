import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MediaRepository {
  final _supabase = Supabase.instance.client;

  Future<String?> uploadCategoryImage(String fileName, Uint8List fileBytes) async {
    return _uploadImage('categories', 'category_images', fileName, fileBytes);
  }

  Future<String?> uploadFunctionImage(String fileName, Uint8List fileBytes) async {
    return _uploadImage('functions', 'event_images', fileName, fileBytes);
  }

  Future<String?> _uploadImage(String bucket, String folder, String fileName, Uint8List fileBytes) async {
    try {
      final String path = '$folder/${DateTime.now().millisecondsSinceEpoch}_$fileName';
      
      await _supabase.storage.from(bucket).uploadBinary(
            path,
            fileBytes,
            fileOptions: const FileOptions(
              upsert: true,
              contentType: 'image/png',
            ),
          );

      return _supabase.storage.from(bucket).getPublicUrl(path);
    } catch (e) {
      debugPrint('Upload Error ($bucket): $e');
      rethrow;
    }
  }
}
