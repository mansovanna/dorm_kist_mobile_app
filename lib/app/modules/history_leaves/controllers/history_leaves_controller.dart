// ignore_for_file: avoid_print, strict_top_level_inference, unnecessary_overrides

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/leave_response.model.dart';
import 'package:app_school_dorm/app/data/providers/leave_request_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HistoryLeavesController extends GetxController {
  final LeaveRequestApiProvider leaveRequestApiProvider =
      LeaveRequestApiProvider();
  final isSelectIndex = 0.obs;
  final pageStatus = [
    {'name': 'ទាំងអស់', 'value': ''},
    {'name': 'កំពង់ពិនិត្យ', 'value': 'pending'},
    {'name': 'អនុម័ត', 'value': 'approved'},
    {'name': 'បដិសេធន៍', 'value': 'rejected'},
  ].obs;

  final isLoading = false.obs;
  final isSatatus = ''.obs;
  final perPage = 10.obs;
  final page = 1.obs;
  final data = Rxn<LeaveResponseModel>();

  @override
  void onInit() async {
    super.onInit();
    await Future.wait([
      getAllData(
        status: isSatatus.value,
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

  Future<void> getAllData({
    String status = '',
    int perPage = 10,
    int page = 1,
  }) async {
    isLoading.value = true;

    try {
      final res = await leaveRequestApiProvider.getLeaves(
        status: status,
        perPage: perPage,
        page: page,
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        data.value = LeaveResponseModel.fromJson(res.data);
      } else {
        Get.snackbar(
          'Error',
          'Status code: ${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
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

  Future<void> loadMore() async {
    if (data.value?.data?.nextPageUrl == null) return;

    final nextPage = (data.value?.data?.currentPage ?? 1) + 1;

    await getAllData(page: nextPage, perPage: data.value?.data?.perPage ?? 10);
  }
}
