import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageDownloadService {
  final Dio _dio = Dio();

  Future<File?> downloadImageToDownloads({
    required String imageUrl,
    required String fileName,
    Function(int received, int total)? onReceiveProgress,
  }) async {
    try {
      final status = await Permission.storage.request();
      if (!status.isGranted) {
        print('Storage permission denied');
        return null;
      }

      final directory = await getDownloadsDirectory();
      if (directory == null) {
        throw Exception('Cannot access Downloads folder');
      }

      final filePath = '${directory.path}/$fileName';
      print('📥 Downloading: $imageUrl');
      print('💾 Saving to: $filePath');

      // 3️⃣ ដាក់ឱ្យដាច់
      await _dio.download(
        imageUrl,
        filePath,
        onReceiveProgress:
            onReceiveProgress ??
            (received, total) {
              if (total != -1) {
                double progress = (received / total) * 100;
                print('📊 Progress: ${progress.toStringAsFixed(0)}%');
              }
            },
      );

      // 4️⃣ ពិនិត្យឯកសារ
      final file = File(filePath);
      if (await file.exists()) {
        print('✅ File saved: $filePath');
        print('📦 File size: ${await file.length()} bytes');
        return file;
      }

      return null;
    } on DioException catch (e) {
      print('❌ Download error: ${e.message}');
      rethrow;
    } catch (e) {
      print('❌ Error: $e');
      rethrow;
    }
  }

  Future<File?> downloadImageToExternalStorage({
    required String imageUrl,
    required String fileName,
    Function(int received, int total)? onReceiveProgress,
  }) async {
    try {
      final status = await Permission.storage.request();
      if (!status.isGranted) {
        print('❌ Storage permission denied');
        return null;
      }

      // ដែលបង្កើត Custom folder
      final directory = Directory('/storage/emulated/0/Download');
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      final filePath = '${directory.path}/$fileName';
      print('📥 Downloading: $imageUrl');
      print('💾 Saving to: $filePath');

      await _dio.download(
        imageUrl,
        filePath,
        onReceiveProgress: onReceiveProgress,
      );

      final file = File(filePath);
      if (await file.exists()) {
        print('✅ File saved: $filePath');
        return file;
      }

      return null;
    } catch (e) {
      print('❌ Error: $e');
      rethrow;
    }
  }
}
