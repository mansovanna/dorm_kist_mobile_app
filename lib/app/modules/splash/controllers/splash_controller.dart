// ignore_for_file: avoid_print, unnecessary_overrides

import 'dart:convert';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/user_model.dart';
import 'package:app_school_dorm/app/data/providers/auth_provider.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  final AuthProvider authProvider = AuthProvider();
  final user = Rxn<UserModel>();
  final isLoading = false.obs;

  final count = 0.obs;
  @override
  void onInit() {
    getUser();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void getUser() async {
    isLoading.value = true;

    try {
      final res = await authProvider.me();

      if (res.statusCode == 200 || res.statusCode == 201) {
        //
        user.value = UserModel.fromJson(res.data);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', jsonEncode(res.data));

        Get.offAllNamed(Routes.LAYOUT);
      } else {
        Get.snackbar(
          'Error',
          'Unauthenticated-${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
        Get.offAllNamed(Routes.LOGIN);
      }
      // print(res.statusCode);
    } catch (e) {
      // print(e);
      Get.snackbar(
        'Error:',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
