import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/storage_service.dart';
import '../common/custom_toast.dart';

/// ResourcesTab - Shared files and resources with Firebase integration
class ResourcesTab extends StatefulWidget {
  final String groupId;

  const ResourcesTab({super.key, required this.groupId});

  @override
  State<ResourcesTab> createState() => _ResourcesTabState();
}

class _ResourcesTabState extends State<ResourcesTab> {
  final StorageService _storageService = StorageService();
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildResourcesList(),
        if (!_isUploading) _buildUploadFAB(),
      ],
    );
  }

  Widget _buildResourcesList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('groups')
          .doc(widget.groupId)
          .collection('resources')
          .orderBy('uploadedAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  'Error loading resources',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ],
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState();
        }

        final resources = snapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: resources.length,
          itemBuilder: (context, index) {
            final resourceData = resources[index].data() as Map<String, dynamic>;
            return _buildResourceCard(context, resourceData, index);
          },
        );
      },
    );
  }

  Widget _buildResourceCard(BuildContext context, Map<String, dynamic> resourceData, int index) {
    final fileType = _storageService.getFileType(resourceData['type'] ?? 'unknown');
    final fileIcon = _storageService.getFileIcon(fileType);
    final fileColor = _getFileColor(resourceData['type'] ?? 'unknown');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // File icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: fileColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Icon(fileIcon, color: fileColor, size: 24),
              ),
            ),

            const SizedBox(width: 12),

            // File info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // File name
                  Text(
                    resourceData['name'] ?? 'Unknown File',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 4),

                  // File details
                  Row(
                    children: [
                      Text(
                        '${_storageService.formatFileSize(resourceData['size'] ?? 0)} • ${resourceData['type']?.toString().toUpperCase() ?? 'UNKNOWN'}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  // Upload info
                  Text(
                    'by ${resourceData['uploadedByName'] ?? 'Unknown'}',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // Download button
            OutlinedButton(
              onPressed: () {
                _downloadFile(resourceData['url'], resourceData['name']);
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                minimumSize: Size.zero,
                side: BorderSide(color: AppColors.primaryBlue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.download, size: 16, color: AppColors.primaryBlue),
                  const SizedBox(width: 4),
                  Text(
                    'Download',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(delay: (index * 50).ms).slideY(begin: 0.1, end: 0),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '📁',
            style: TextStyle(fontSize: 64, color: AppColors.gray400),
          ),
          const SizedBox(height: 16),
          Text(
            'No resources yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Be the first to share a resource!',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadFAB() {
    return Positioned(
      right: 16,
      bottom: 16,
      child: FloatingActionButton(
        onPressed: _handleUpload,
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(Icons.upload_file, color: Colors.white),
      ).animate().scale(delay: 300.ms, duration: 500.ms, curve: Curves.elasticOut),
    );
  }

  Future<void> _handleUpload() async {
    setState(() => _isUploading = true);

    try {
      // Pick file (returns dart:io File)
      final File? pickedFile = await _storageService.pickFile();

      if (pickedFile == null) {
        setState(() => _isUploading = false);
        return;
      }

      // Get file info
      final fileName = pickedFile.path.split('/').last.split('\\').last;
      final fileSize = await pickedFile.length();
      final fileExtension = fileName.split('.').last;
      final fileType = _storageService.getFileType(fileExtension);

      // Show upload dialog
      _showUploadDialog(fileName);

      // Upload file to Firebase Storage
      final filePath = 'groups/${widget.groupId}/resources/${DateTime.now().millisecondsSinceEpoch}_$fileName';
      final downloadUrl = await _storageService.uploadFile(pickedFile, filePath);

      // Close progress dialog
      if (mounted) Navigator.of(context).pop();

      if (downloadUrl != null) {
        // Add resource to Firestore
        await FirebaseFirestore.instance
            .collection('groups')
            .doc(widget.groupId)
            .collection('resources')
            .add({
          'name': fileName,
          'type': fileType,
          'size': fileSize,
          'url': downloadUrl,
          'uploadedBy': FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
          'uploadedByName': FirebaseAuth.instance.currentUser?.displayName ?? 'Anonymous',
          'uploadedAt': FieldValue.serverTimestamp(),
        });

        if (mounted) {
          CustomToast.show(
            context,
            'File uploaded successfully!',
            ToastType.success,
          );
        }
      } else {
        if (mounted) {
          CustomToast.show(
            context,
            'Upload failed. Please try again.',
            ToastType.error,
          );
        }
      }
    } catch (e) {
      print('Upload error: $e');
      if (mounted) {
        Navigator.of(context).pop();
        CustomToast.show(
          context,
          'Upload failed: $e',
          ToastType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  void _showUploadDialog(String fileName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Uploading $fileName...'),
          ],
        ),
      ),
    );
  }

  void _downloadFile(String? url, String? fileName) {
    if (url == null || url.isEmpty) {
      CustomToast.show(
        context,
        'File not available for download',
        ToastType.error,
      );
      return;
    }

    CustomToast.show(
      context,
      'Opening $fileName...',
      ToastType.info,
    );

    // TODO: Implement actual file download using url_launcher
    // launch(url);
  }

  Color _getFileColor(String type) {
    switch (type.toLowerCase()) {
      case 'pdf':
        return Colors.red;
      case 'presentation':
        return Colors.orange;
      case 'document':
        return Colors.blue;
      case 'image':
        return Colors.green;
      case 'video':
        return Colors.purple;
      default:
        return AppColors.gray500;
    }
  }
}
