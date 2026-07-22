// ignore_for_file: unnecessary_overrides, avoid_print

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/announcemtn_reponse.model.dart';
import 'package:app_school_dorm/app/data/providers/announcement_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AnnouncementDetailController extends GetxController {
  final AnnouncementApiProvider announcementApiProvider =
      AnnouncementApiProvider();
  final data = Rxn<AnnouncementResponseModel>();

  final isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    getByID(id: Get.arguments['id']);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }

  String? formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('dd-MM-yyyy').format(dateTime);
    } catch (e) {
      // print('Date format error: $e');
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      return null;
    }
  }

  void getByID({required int id}) async {
    isLoading.value = true;

    try {
      final res = await announcementApiProvider.getAnnountByID(id: id);
      if (res.statusCode == 200) {
        data.value = AnnouncementResponseModel.fromJson(res.data);
        // print(data.value!.message);
      }
    } catch (e) {
      // print(e);
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
