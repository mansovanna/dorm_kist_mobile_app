// ignore_for_file: unnecessary_overrides, avoid_print

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/stays_model.dart';
import 'package:app_school_dorm/app/data/providers/stay_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StaysController extends GetxController {
  final StayApiProvider stayApiProvider = StayApiProvider();

  final isLoading = false.obs;
  final perPage = 25.obs;
  final page = 1.obs;
  final data = Rxn<StayResponseApiModel>();

  // --------------------------------
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  // -----------
  String toTitleCase(String text) {
    return text
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1).toLowerCase()
              : '',
        )
        .join(' ');
  }

  String? formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('dd MMM, yyyy').format(dateTime);
    } catch (e) {
      // print('Date format error: $e');
      return null;
    }
  }

  Future<void> getData({int? perPage = 25, int? page = 1}) async {
    isLoading.value = true;

    try {
      final res = await stayApiProvider.getStay(perPage: perPage, page: page);
      if (res.statusCode == 200) {
        data.value = StayResponseApiModel.fromJson(res.data);
      } else {
        Get.snackbar(
          "Error",
          'This is Response status Code: ${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
      // print(res.statusCode);
    } catch (e) {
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
