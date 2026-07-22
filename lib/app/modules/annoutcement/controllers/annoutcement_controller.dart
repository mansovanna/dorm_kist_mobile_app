// ignore_for_file: non_constant_identifier_names, avoid_print

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/announcement_response_list.model.dart';
import 'package:app_school_dorm/app/data/providers/announcement_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AnnoutcementController extends GetxController {
  final AnnouncementApiProvider announcementApiProvider =
      AnnouncementApiProvider();

  final isLoading = false.obs;
  final data = Rxn<AnnouncementResponseListModel>();
  final searchController = TextEditingController();
  final per_page = 10.obs;
  final page = 1.obs;
  @override
  void onInit() {
    super.onInit();
    getDataAll(
      search: searchController.text,
      per_page: per_page.value,
      page: page.value,
    );
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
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

  void getDataAll({String? search, int? per_page, int? page}) async {
    isLoading.value = true;

    try {
      final res = await announcementApiProvider.getAllAnnount(
        search: search,
        perPage: per_page,
        page: page,
      );
      if (res.statusCode == 200) {
        data.value = AnnouncementResponseListModel.fromJson(res.data);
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
