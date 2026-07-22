// ignore_for_file: unnecessary_overrides

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/payment.response.api.model.dart';
import 'package:app_school_dorm/app/data/providers/payment_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HistoryPaymentController extends GetxController {
  final PaymentApiProvider paymentApiProvider = PaymentApiProvider();
  final isLoading = false.obs;
  final data = Rxn<PaymentReponseApiModel>();
  final perPage = 20.obs;
  final page = 1.obs;
  final status = ''.obs;

  final isSelectIndex = 0.obs;
  final pageStatus = [
    {'name': 'ទាំងអស់', 'value': ''},
    {'name': 'កំពង់ពិនិត្យ', 'value': 'pending'},
    {'name': 'អនុម័ត', 'value': 'approved'},
    {'name': 'បដិសេធន៍', 'value': 'rejected'},
  ].obs;

  @override
  void onInit() {
    super.onInit();
    Future.wait([
      getHistory(
        status: status.value,
        perPage: perPage.value,
        page: page.value,
      ),
    ]);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void setModeSelect(value) {
    isSelectIndex.value = value;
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
        "Error",
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      return null;
    }
  }

  // ------------
  Future<void> getHistory({
    String? status,
    int? perPage = 1,
    int? page = 1,
  }) async {
    isLoading.value = true;

    try {
      final res = await paymentApiProvider.getAlls(
        status: status,
        perPage: perPage,
        page: page,
      );

      if (res.statusCode == 200) {
        data.value = PaymentReponseApiModel.fromJson(res.data);
      } else {
        Get.snackbar(
          "Error",
          'Problem at status: ${res.statusCode}'.toString(),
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
