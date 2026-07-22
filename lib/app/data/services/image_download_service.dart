import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageDownloadService {
  final Dio _dio = Dio();

  Future<File?> downloadAndSaveToGallery({
    required String imageUrl,
    required String fileName,
    Function(double progress)? onProgress,
  }) async {
    try {
      // ✅ Permission (Android 13+ safe)
      if (Platform.isAndroid) {
        await Permission.photos.request();
        await Permission.notification.request();
      }

      // 📁 App temp directory first
      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/$fileName';

      // 📥 Download file
      await _dio.download(
        imageUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total > 0) {
            final progress = received / total;
            onProgress?.call(progress);
            print('📊 ${(progress * 100).toStringAsFixed(0)}%');
          }
        },
      );

      final file = File(filePath);

      if (!await file.exists()) {
        return null;
      }

      // 📸 Save to Gallery (IMPORTANT PART)
      await Gal.putImage(file.path);

      print('✅ Saved to Gallery: ${file.path}');
      return file;
    } catch (e) {
      print('❌ Download Error: $e');
      return null;
    }
  }
}
