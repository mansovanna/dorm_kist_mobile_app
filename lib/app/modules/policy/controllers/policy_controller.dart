// ignore_for_file: unnecessary_overrides

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/policy.response.api.model.dart';
import 'package:app_school_dorm/app/data/providers/policy_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PolicyController extends GetxController {
  final PolicyApiProvider policyApiProvider = PolicyApiProvider();

  final isLoading = false.obs;
  final search = ''.obs;
  final perPage = 10.obs;
  final page = 1.obs;
  final data = Rxn<PolicyResponseApiModel>();

  @override
  void onInit() {
    super.onInit();
    Future.wait([getData()]);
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

  Future<void> getData({String? search, int perPage = 10, int page = 1}) async {
    isLoading.value = true;

    try {
      final res = await policyApiProvider.getData(
        search: search,
        perPage: perPage,
        page: page,
      );

      if (res.statusCode == 200) {
        data.value = PolicyResponseApiModel.fromJson(res.data);
      } else {
        Get.snackbar(
          "Error",
          'Contention status ${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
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
