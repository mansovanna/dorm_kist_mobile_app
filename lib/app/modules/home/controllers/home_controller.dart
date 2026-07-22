// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/announcemtn_reponse.model.dart';
import 'package:app_school_dorm/app/data/models/staff_response.model.dart';
import 'package:app_school_dorm/app/data/models/user_model.dart';
import 'package:app_school_dorm/app/data/providers/announcement_api_provider.dart';
import 'package:app_school_dorm/app/data/providers/staff_api_provider.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends GetxController {
  final StaffApiProvider staffApiProvider = StaffApiProvider();
  final AnnouncementApiProvider announcementApiProvider =
      AnnouncementApiProvider();
  late ExpandablePageController pageController;

  Rxn<UserModel> currenUser = Rxn<UserModel>();
  Rxn<StaffReponseModel> staffs = Rxn<StaffReponseModel>();
  Rxn<AnnouncementResponseModel> announts = Rxn<AnnouncementResponseModel>();
  final isLoading = false.obs;
  final isLoadingAnnoucement = false.obs;
  final isLoadingStaff = false.obs;

  @override
  void onInit() {
    super.onInit();
    pageController = ExpandablePageController(itemCount: 10);
    getProfile();
    Future.wait([getStaffs(), getOnyAnnount()]);
  }

  @override
  void onReady() {
    super.onReady();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (pageController.hasClients) {
        pageController.jumpToPage(2);
      }
    });
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // get current use
  Future<void> getProfile() async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString('user');

      if (data == null) {
        currenUser.value = null;
        return;
      }

      currenUser.value = UserModel.fromJson(jsonDecode(data));
      // print('------------------------------ ${currenUser.value!.firstName}');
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
  // End get curren user

  // get staff list
  Future<void> getStaffs() async {
    isLoadingStaff.value = true;

    try {
      final res = await staffApiProvider.getStaffAll();

      if (res.statusCode == 200 || res.statusCode == 201) {
        //
        staffs.value = StaffReponseModel.fromJson(res.data);
        // pageController = ExpandablePageController(
        //   itemCount: staffs.value!.data!.data!.length,
        // );
      }

      // print('Staff is: ${res.data}');
    } catch (e) {
      // print(e);
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoadingStaff.value = false;
    }
  }

  // ------------
  Future<void> getOnyAnnount() async {
    isLoadingAnnoucement.value = true;

    try {
      final res = await announcementApiProvider.getOnlyAnnount();

      if (res.statusCode == 200 || res.statusCode == 201) {
        announts.value = AnnouncementResponseModel.fromJson(res.data);
      }

      // print('This Ann: ${announts.value!.data}');
    } catch (e) {
      // print(e);
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoadingAnnoucement.value = false;
    }
  }

  // Add this helper method in your controller or widget:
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
}
