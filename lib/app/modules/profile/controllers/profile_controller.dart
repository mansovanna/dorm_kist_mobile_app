// ignore_for_file: non_constant_identifier_names, no_leading_underscores_for_local_identifiers

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/providers/auth_provider.dart';
import 'package:app_school_dorm/app/data/services/storage_service.dart';
import 'package:app_school_dorm/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  final AuthProvider authProvider = AuthProvider();
  final homeController = Get.find<HomeController>();
  late GlobalKey<FormState> formKey;
  var isSwitchedOn = false.obs;
  var isLoading = false.obs;

  final StorageService _storageService = StorageService();
  final TextEditingController password_old = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController password_confirm = TextEditingController();
  final passwordOldError = ''.obs;
  final passwordError = ''.obs;
  final passwordConfirmError = ''.obs;
  final isShowPass = true.obs;

  @override
  void onInit() {
    password_old.text;
    password.text;
    password_confirm.text;
    passwordOldError.value = '';
    passwordError.value = '';
    passwordConfirmError.value = '';
    super.onInit();
    formKey = GlobalKey<FormState>();
  }

  @override
  void onReady() {
    super.onReady();
    getSwitchAnn();
  }

  @override
  void onClose() {
    super.onClose();
    password.dispose();
    password_old.dispose();
    password_confirm.dispose();
    passwordOldError.value = '';
    passwordError.value = '';
    passwordConfirmError.value = '';
  }

  // Block validate

  String? validatePasswordOld(String? value) {
    if (value == null || value.isEmpty) {
      passwordOldError.value = 'Password old is required';
      return passwordOldError.value;
    }
    passwordOldError.value = '';
    return null;
  }

  String? validatePassword(String? value) {
    final _hasUppercase = RegExp(r'[A-Z]');
    final _hasLowercase = RegExp(r'[a-z]');
    final _hasDigits = RegExp(r'[0-9]');
    final _hasSpecialCharacters = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
    if (value == null || value.isEmpty) {
      passwordError.value = 'Password is required';
      return passwordError.value;
    }

    if (value.length < 8) {
      passwordError.value = 'Must be at least 8 characters long.';
      return passwordError.value;
    }
    if (!_hasUppercase.hasMatch(value)) {
      passwordError.value = 'Must contain at least one uppercase letter.';
      return passwordError.value;
    }
    if (!_hasLowercase.hasMatch(value)) {
      passwordError.value = 'Must contain at least one lowercase letter.';
      return passwordError.value;
    }
    if (!_hasDigits.hasMatch(value)) {
      passwordError.value = 'Must contain at least one number.';
      return passwordError.value;
    }
    if (!_hasSpecialCharacters.hasMatch(value)) {
      passwordError.value = 'Must contain at least one special character.';
      return passwordError.value;
    }
    passwordError.value = '';
    return null;
  }

  String? validatePasswordConfirm(String? value) {
    if (value == null || value.isEmpty) {
      passwordConfirmError.value = 'Password Confirm is required';
      return passwordConfirmError.value;
    }
    passwordConfirmError.value = '';
    return null;
  }

  String? validteCheckPassVsPassconfirm(String? pass, String? passCon) {
    if (pass != passCon) {
      passwordConfirmError.value = 'Password is not much!';
      return passwordConfirmError.value;
    }
    passwordConfirmError.value = '';
    return null;
  }

  bool validateForm() {
    final isValidatPasswrodOld = validatePasswordOld(password_old.text) == null;
    final isValidatePassword = validatePassword(password.text) == null;
    final isValidatePasswordConfirm =
        validatePasswordConfirm(password_confirm.text) == null;
    final isValidateCheckPassAndPass =
        validteCheckPassVsPassconfirm(password.text, password_confirm.text) ==
        null;
    return isValidatPasswrodOld &&
        isValidatePassword &&
        isValidatePasswordConfirm &&
        isValidateCheckPassAndPass;
  }
  // End Block validate

  // Block Submit

  // End Block Submit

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
      final res = await authProvider.changePassword(
        newPassword: password.text,
        oldPassword: password_old.text,
      );

      // print(res.statusCode);
      if (res.statusCode == 200 || res.statusCode == 201) {
        Get.snackbar(
          'ជោគជ័យ',
          'បានធ្វើបច្ចុប្បន្នភាពដោយជោគជ័យ',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.successDark2Color,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        resetForMPass();

        Future.delayed(const Duration(seconds: 2), () {
          Get.back();
        });
      } else if (res.statusCode == 400) {
        passwordOldError.value = res.data['message'].toString();
      } else {
        Get.snackbar(
          'Error',
          res.data?['message']?.toString() ?? 'មានបញ្ហាកើតឡើង',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // print(e);
      Get.snackbar(
        'Error',
        'Can\'t update',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Block reset
  void resetForMPass() {
    password_old.clear();
    password.clear();
    password_confirm.clear();
  }

  /// Get switch announcement state from storage
  Future<void> getSwitchAnn() async {
    try {
      isLoading.value = true;
      final isBool = _storageService.getBool('isBoolAnnount') ?? false;
      isSwitchedOn.value = isBool;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load announcement preference');
      // print('getSwitchAnn error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Toggle announcement notifications
  Future<void> toggleSwitch(bool value) async {
    try {
      isSwitchedOn.value = value;
      await _storageService.saveBool("isBoolAnnount", value);

      // Optional: Show confirmation
      String message = value
          ? 'Announcements enabled'
          : 'Announcements disabled';
      Get.snackbar('Success', message, duration: const Duration(seconds: 1));
    } catch (e) {
      // Revert if save fails
      isSwitchedOn.value = !value;
      Get.snackbar(
        'Error',
        'Failed to save preference',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      // print('toggleSwitch error: $e');
    }
  }

  // /// Logout user
  Future<void> logout() async {
    isLoading.value = true;
    try {
      final res = await authProvider.logout();

      if (res.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();

        Get.offAllNamed('/login');
      }
    } catch (e) {
      Get.snackbar(
        'logout error:',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      // print('logout error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
