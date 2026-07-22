// ignore_for_file: unnecessary_overrides

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/payment_detail.model.dart';
import 'package:app_school_dorm/app/data/providers/payment_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PaymentDetailController extends GetxController {
  final PaymentApiProvider paymentApiProvider = PaymentApiProvider();
  final isLoading = false.obs;
  final data = Rxn<PaymentDetailModel>();

  @override
  void onInit() async {
    super.onInit();
    await Future.wait([getByID(id: Get.arguments['id'])]);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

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
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }
  }

  // -----------------
  Future<void> getByID({required int id}) async {
    isLoading.value = true;

    try {
      final res = await paymentApiProvider.getByID(id: id);

      if (res.statusCode == 200) {
        //
        data.value = PaymentDetailModel.fromJson(res.data);
      } else {
        Get.snackbar(
          "Error",
          'Problem at status: ${res.statusCode}'.toString(),
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
      // print(res.data);
    } catch (e) {
      Get.snackbar(
        "Error",
        'Problem at status: $e'.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
