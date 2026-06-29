// ignore_for_file: avoid_print

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/providers/leave_request_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeaveRequestController extends GetxController {
  final LeaveRequestApiProvider leaveRequestApiProvider =
      LeaveRequestApiProvider();
  late TextEditingController startDateController;
  late TextEditingController endDateController;
  late TextEditingController reasonController;
  late GlobalKey<FormState> formKey;
  final startDateError = ''.obs;
  final endDateError = ''.obs;
  final reasonError = ''.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    startDateController = TextEditingController();
    endDateController = TextEditingController();
    reasonController = TextEditingController();

    super.onInit();
    formKey = GlobalKey<FormState>();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    startDateController.dispose();
    endDateController.dispose();
    reasonController.dispose();
    startDateError.value = '';
    endDateError.value = '';
    reasonError.value = '';
    super.onClose();
    formKey = GlobalKey<FormState>();
  }

  String? validateStartDate(String? value) {
    if (value == null || value.isEmpty) {
      startDateError.value = 'Start Date is required';
      return startDateError.value;
    }
    startDateError.value = '';
    return null;
  }

  String? validateEndDate(String? value) {
    if (value == null || value.isEmpty) {
      endDateError.value = 'End Date is required';
      return startDateError.value;
    }
    endDateError.value = '';
    return null;
  }

  String? validateReason(String? value) {
    if (value == null || value.isEmpty) {
      reasonError.value = 'Reason is required';
      return reasonError.value;
    }
    reasonError.value = '';
    return null;
  }

  bool validateForm() {
    final isValidatStartDate =
        validateStartDate(startDateController.text) == null;
    final isValidatEndDate = validateEndDate(endDateController.text) == null;
    final isValidatReason = validateReason(reasonController.text) == null;
    return isValidatStartDate && isValidatEndDate && isValidatReason;
  }

  void submitForm() async {
    if (!validateForm()) {
      Get.snackbar(
        'Error',
        'Please fill all fields correctly',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
      final res = await leaveRequestApiProvider.requestLeave(
        startDate: startDateController.text,
        endDate: endDateController.text,
        reason: reasonController.text,
      );
      if (res.statusCode == 200) {
        // print(res.data);
        Get.snackbar(
          'Success',
          'You request leave success',
          backgroundColor: AppColors.successDarkColor,
          colorText: Colors.white,
          // showProgressIndicator: true,
        );
        clearData();
      }
      // print(res.statusCode);
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        showProgressIndicator: true,
      );
      // print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void clearData() {
    startDateController.clear();
    endDateController.clear();
    reasonController.clear();
  }
}
