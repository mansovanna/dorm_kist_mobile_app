// ignore_for_file: avoid_print, unnecessary_overrides

import 'dart:convert';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/login_response.model.dart';
import 'package:app_school_dorm/app/data/providers/auth_provider.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final AuthProvider authProvider = AuthProvider();
  final loginResponse = Rxn<LoginResponse>();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final isShowPass = false.obs;
  final loginError = ''.obs;
  final passError = ''.obs;
  final isLoading = false.obs;
  final formKkey = GlobalKey<FormState>();
  final data = Rxn<LoginResponse>();

  // ----------------------------------

  @override
  void onInit() {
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

  String? validateLogin(String? value) {
    if (value == null || value.isEmpty) {
      loginError.value = 'Id card is required';
      return loginError.value;
    }
    loginError.value = '';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      passError.value = 'Password is required';
      return passError.value;
    }
    if (value.length < 6) {
      passError.value = 'Password must be at least 6 characters';
      return passError.value;
    }
    passError.value = '';
    return null;
  }

  bool validateForm() {
    final isValidLogin = validateLogin(loginController.text) == null;
    final isValidPassword = validatePassword(passwordController.text) == null;
    return isValidLogin && isValidPassword;
  }

  void setPassw() {
    isShowPass.value = !isShowPass.value;
  }

  // ----------------
  Future<void> submitForm() async {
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
      final res = await authProvider.login(
        login: loginController.text,
        password: passwordController.text,
      );

      if (res.statusCode == 200) {
        data.value = LoginResponse.fromJson(res.data);
        final prefs = await SharedPreferences.getInstance();

        prefs.setString('token', data.value!.accessToken.toString());
        prefs.setString('user', jsonEncode(data.value!.data));
        // ------------------------------------------------------
        Get.snackbar(
          "Sucess",
          'Login Success!',
          backgroundColor: AppColors.successDark2Color,
          colorText: Colors.white,
        );

        Get.offAllNamed(Routes.SPLASH);
      } else if (res.statusCode == 401) {
        //
        passError.value = 'Invalid password';
      } else {
        //
        loginError.value = 'User not found';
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
