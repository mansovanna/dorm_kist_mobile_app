// ignore_for_file: avoid_print, unnecessary_overrides

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/staff_response.model.dart';
import 'package:app_school_dorm/app/data/providers/staff_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StaffsController extends GetxController {
  final StaffApiProvider staffApiProvider = StaffApiProvider();

  final data = Rxn<StaffReponseModel>();
  final isLoading = false.obs;

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    getStaffs();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getStaffs() async {
    isLoading.value = true;
    try {
      final res = await staffApiProvider.getStaffAll();

      if (res.statusCode == 200) {
        data.value = StaffReponseModel.fromJson(res.data);
      } else {
        Get.snackbar(
          'Error',
          'Status code: ${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }

      // print(res.statusCode);
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
