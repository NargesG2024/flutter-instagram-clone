import 'dart:typed_data';
import 'dart:io';
import 'package:flutter_instagram_clone/features/storage/domain/storage_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseStorageRepo implements StorageRepo {
  SupabaseClient get supabase => Supabase.instance.client;

  /*

PROFLE IMAGES upload images to storage

*/

  // mobile platform
  @override
  Future<String?> uploadProfileImageMobile(String path, String fileName) {
    return _uploadFile(path, fileName, "profile_images");
  }

  // web platform
  @override
  Future<String?> uploadProfileImageWeb(Uint8List fileBytes, String fileName) {
    return _uploadFileBytes(fileBytes, fileName, "profile_images");
  }

  /*

POST IMAGES upload images to storage

*/

  @override
  Future<String?> uploadPostImageMobile(String path, String fileName) {
    return _uploadFile(path, fileName, "post_images");
  }

  @override
  Future<String?> uploadPostImageWeb(Uint8List fileBytes, String fileName) {
    return _uploadFileBytes(fileBytes, fileName, "post_images");
  }

  /*
HELPER METHODS to upload files to storage

*/

  // mobile platforms (file)

  Future<String?> _uploadFile(
    String path,
    String fileName,
    String folder,
  ) async {
    try {
      // get file

      final file = File(path);
      final filePath = '$folder/$fileName';

      // upload
      await supabase.storage
          .from('profilebucket')
          .upload(filePath, file, fileOptions: const FileOptions(upsert: true));

      // Get public URL
      return supabase.storage.from('profilebucket').getPublicUrl(filePath);
    } catch (e) {
      print("Upload error: $e");
      return null;
    }
  }

  // web platforms (bytes)

  Future<String?> _uploadFileBytes(
    Uint8List fileBytes,
    String fileName,
    String folder,
  ) async {
    try {
      final filePath = '$folder/$fileName';

      await supabase.storage
          .from('profilebucket')
          .uploadBinary(
            filePath,
            fileBytes,
            fileOptions: const FileOptions(upsert: true),
          );

      return supabase.storage.from('profilebucket').getPublicUrl(filePath);
    } catch (e) {
      print("Upload bytes error: $e");
      return null;
    }
  }
}
