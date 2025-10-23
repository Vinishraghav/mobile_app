import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path/path.dart' as path;
import '../../../core/constants/app_colors.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/services/auth_service.dart';
import '../../common/custom_toast.dart';

/// ResourcesTab - Shared files and resources with Firebase integration
class ResourcesTab extends StatefulWidget {
  final String groupId;

  const ResourcesTab({super.key, required this.groupId});

  @override
  State<ResourcesTab> createState() => _ResourcesTabState();
}

class _ResourcesTabState extends State<ResourcesTab> {
  final StorageService _storageService = StorageService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildResourcesList(),
        _buildUploadFAB(),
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
                child: Text(
                  fileIcon,
                  style: TextStyle(fontSize: 24),
                ),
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
                  ),

                  const SizedBox(height: 4),

                  // File details
                  Row(
                    children: [
                      Text(
                        '${_storageService.formatFileSize(resourceData['size'] ?? 0)} • ${resourceData['type']?.toUpperCase() ?? 'UNKNOWN'}',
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
                    'by ${resourceData['uploadedByName'] ?? 'Unknown'} • ${resourceData['timeAgo'] ?? 'Recently'}',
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
    // Pick file
    final pickedFile = await _storageService.pickFile();

    if (pickedFile == null) return;

    // Show upload progress dialog
    _showUploadDialog(pickedFile.name);

    try {
      // Upload file
      final downloadUrl = await _storageService.uploadFile(
        filePath: pickedFile.path!,
        fileName: pickedFile.name,
        groupId: widget.groupId,
        onProgress: (progress) {
          // Update progress in dialog if needed
          print('Upload progress: ${(progress * 100).toStringAsFixed(1)}%');
        },
      );

      // Close progress dialog
      Navigator.of(context).pop();

      if (downloadUrl != null) {
        // Add resource to Firestore
        await FirebaseFirestore.instance
            .collection('groups')
            .doc(widget.groupId)
            .collection('resources')
            .add({
          'name': pickedFile.name,
          'type': _storageService.getFileType(path.extension(pickedFile.name).replaceFirst('.', '')),
          'size': pickedFile.size,
          'url': downloadUrl,
          'uploadedBy': _authService.currentUserId,
          'uploadedByName': _authService.currentUser?.displayName ?? 'Anonymous',
          'uploadedAt': FieldValue.serverTimestamp(),
        });

        CustomToast.show(
          context,
          'File uploaded successfully!',
          ToastType.success,
        );
      } else {
        CustomToast.show(
          context,
          'Upload failed. Please try again.',
          ToastType.error,
        );
      }
    } catch (e) {
      Navigator.of(context).pop();
      CustomToast.show(
        context,
        'Upload failed: $e',
        ToastType.error,
      );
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

    // In a real app, you would use url_launcher to open the file
    CustomToast.show(
      context,
      'Opening $fileName...',
      ToastType.info,
    );

    // TODO: Implement actual file download/open functionality
    // You can use url_launcher: ^6.2.2 for this
  }

  Color _getFileColor(String type) {
    switch (type.toLowerCase()) {
      case 'pdf':
        return Colors.red;
      case 'ppt':
      case 'pptx':
        return Colors.orange;
      case 'doc':
      case 'docx':
        return Colors.blue;
      case 'image':
        return Colors.green;
      case 'video':
        return Colors.purple;
      case 'link':
        return Colors.teal;
      default:
        return AppColors.gray500;
    }
  }
}
