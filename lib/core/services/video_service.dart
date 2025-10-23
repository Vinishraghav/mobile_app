import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';
import 'dart:io';

class VideoService {
  final Dio _dio = Dio();

  // Share video link
  Future<void> shareVideo(String videoUrl, String title) async {
    await Share.share(
      'Check out this video: $title\n$videoUrl',
      subject: title,
    );
  }

  // Download video (for offline viewing)
  Future<String?> downloadVideo(String videoUrl, String filename) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$filename';

      await _dio.download(
        videoUrl,
        filePath,
        onReceiveProgress: (received, total) {
          final progress = (received / total * 100).toStringAsFixed(0);
          print('Download progress: $progress%');
        },
      );

      return filePath;
    } catch (e) {
      print('Download error: $e');
      return null;
    }
  }
}
