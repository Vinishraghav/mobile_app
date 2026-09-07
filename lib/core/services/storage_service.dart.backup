import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as path;

/// StorageService - Handles file uploads to Firebase Storage
///
/// Features:
/// - File picking from device
/// - Upload to Firebase Storage with progress tracking
/// - Delete files from storage
/// - Support for PDFs, docs, images, and presentations
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Pick file from device with specific file types
  Future<PlatformFile?> pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf', 'doc', 'docx', 'ppt', 'pptx',
          'jpg', 'jpeg', 'png', 'gif', 'webp',
          'txt', 'rtf'
        ],
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        return result.files.first;
      }
      return null;
    } catch (e) {
      print('File picker error: $e');
      return null;
    }
  }

  /// Upload file to Firebase Storage with progress callback
  Future<String?> uploadFile({
    required String filePath,
    required String fileName,
    required String groupId,
    Function(double)? onProgress,
  }) async {
    try {
      final file = File(filePath);
      final fileExtension = path.extension(fileName);
      final timestamp = DateTime.now().millisecondsSinceEpoch;

      // Create unique filename with timestamp
      final uniqueFileName = '${timestamp}_${fileName}';
      final ref = _storage.ref().child('groups/$groupId/resources/$uniqueFileName');

      final uploadTask = ref.putFile(file);

      // Listen to upload progress
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        final progress = snapshot.bytesTransferred / snapshot.totalBytes;
        onProgress?.call(progress);
      });

      // Wait for upload to complete
      await uploadTask;

      // Get download URL
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Upload error: $e');
      return null;
    }
  }

  /// Delete file from Firebase Storage
  Future<bool> deleteFile(String downloadUrl) async {
    try {
      final ref = _storage.refFromURL(downloadUrl);
      await ref.delete();
      return true;
    } catch (e) {
      print('Delete error: $e');
      return false;
    }
  }

  /// Get file metadata (size, type, etc.)
  Future<FullMetadata?> getFileMetadata(String downloadUrl) async {
    try {
      final ref = _storage.refFromURL(downloadUrl);
      return await ref.getMetadata();
    } catch (e) {
      print('Error getting metadata: $e');
      return null;
    }
  }

  /// List files in a group resources folder
  Future<List<Reference>> listGroupFiles(String groupId) async {
    try {
      final ref = _storage.ref().child('groups/$groupId/resources/');
      final result = await ref.listAll();
      return result.items;
    } catch (e) {
      print('Error listing files: $e');
      return [];
    }
  }

  /// Get file type from extension
  String getFileType(String extension) {
    extension = extension.toLowerCase();

    if (['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(extension)) {
      return 'image';
    } else if (['pdf'].contains(extension)) {
      return 'pdf';
    } else if (['doc', 'docx'].contains(extension)) {
      return 'document';
    } else if (['ppt', 'pptx'].contains(extension)) {
      return 'presentation';
    } else if (['txt', 'rtf'].contains(extension)) {
      return 'text';
    } else {
      return 'unknown';
    }
  }

  /// Get file icon based on type
  String getFileIcon(String fileType) {
    switch (fileType) {
      case 'image':
        return '🖼️';
      case 'pdf':
        return '📄';
      case 'document':
        return '📝';
      case 'presentation':
        return '📊';
      case 'text':
        return '📃';
      default:
        return '📁';
    }
  }

  /// Format file size for display
  String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
