// ignore_for_file: unnecessary_overrides

import 'dart:io';
import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/providers/auth_provider.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final AuthProvider authProvider = AuthProvider();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final userNameController = TextEditingController();
  final idCardController = TextEditingController();
  final genderController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final addressController = TextEditingController();
  final levelController = TextEditingController();
  final yearController = TextEditingController();
  final majorController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final parentPhoneNumberController = TextEditingController();
  final profileController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordConfirmeController = TextEditingController();

  // --------------------------------
  final firstNameError = ''.obs;
  final lastNameError = ''.obs;
  final userNameError = ''.obs;
  final idCardError = ''.obs;
  final genderError = ''.obs;
  final dateOfBirthError = ''.obs;
  final addressError = ''.obs;
  final levelError = ''.obs;
  final majorError = ''.obs;
  final yearError = ''.obs;
  final phoneNumberError = ''.obs;
  final parentPhoneNumberError = ''.obs;
  final profileError = ''.obs;
  final passError = ''.obs;
  final passConfirmError = ''.obs;

  // --------------------------------
  final isShowPass = false.obs;

  final formKkey = GlobalKey<FormState>();
  final isLoading = false.obs;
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

  void setPassw() {
    isShowPass.value = !isShowPass.value;
  }

  // Helper method to reduce duplication
  String? _validateRequired(
    String? value,
    String fieldName,
    RxString errorField,
  ) {
    if (value == null || value.isEmpty) {
      errorField.value = '$fieldName is required';
      return errorField.value;
    }
    errorField.value = '';
    return null;
  }

  // Simple required field validations
  String? validateFirstName(String? value) =>
      _validateRequired(value, 'First name', firstNameError);

  String? validateLastName(String? value) =>
      _validateRequired(value, 'Last name', lastNameError);

  String? validateUserName(String? value) =>
      _validateRequired(value, 'User name', userNameError);

  String? validateIdCard(String? value) =>
      _validateRequired(value, 'ID Card', idCardError);

  String? validateDateOfBirth(String? value) =>
      _validateRequired(value, 'Date of Birth', dateOfBirthError);

  String? validateGender(String? value) =>
      _validateRequired(value, 'Gender', genderError);

  String? validateAddress(String? value) =>
      _validateRequired(value, 'Address', addressError);

  String? validateLevel(String? value) =>
      _validateRequired(value, 'Level', levelError);

  String? validateYear(String? value) =>
      _validateRequired(value, 'Year', yearError);

  String? validateMajor(String? value) =>
      _validateRequired(value, 'Major', majorError);

  String? validatePhoneNumber(String? value) =>
      _validateRequired(value, 'Phone number', phoneNumberError);

  String? validateParentPhoneNumber(String? value) =>
      _validateRequired(value, 'Parent phone number', parentPhoneNumberError);

  String? validateProfile(String? value) =>
      _validateRequired(value, 'Profile', profileError);

  // Complex validations
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      passError.value = 'Password is required';
      return passError.value;
    }

    if (value.length < 6) {
      passError.value = 'Password must be at least 6 characters';
      return passError.value;
    }

    // Check first character is uppercase
    if (!RegExp(r'^[A-Z]').hasMatch(value)) {
      passError.value = 'Password must start with an uppercase letter';
      return passError.value;
    }

    // Check lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      passError.value = 'Password must contain at least one lowercase letter';
      return passError.value;
    }

    // Check number
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      passError.value = 'Password must contain at least one number';
      return passError.value;
    }

    // Check special character
    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
      passError.value = 'Password must contain at least one special character';
      return passError.value;
    }

    passError.value = '';
    return null;
  }

  String? validatePasswordConfirm(String? value) {
    if (value == null || value.isEmpty) {
      passConfirmError.value = 'Confirm password is required';
      return passConfirmError.value;
    }
    if (value.length < 6) {
      passConfirmError.value = 'Password must be at least 6 characters';
      return passConfirmError.value;
    }
    passConfirmError.value = '';
    return null;
  }

  String? validatePasswordMatch(String? password, String? passwordConfirm) {
    if (password != passwordConfirm) {
      passConfirmError.value = 'Passwords do not match';
      return passConfirmError.value;
    }
    passConfirmError.value = '';
    return null;
  }

  bool validateForm() {
    final isValideteFirstName =
        validateFirstName(firstNameController.text) == null;
    final isValideteLastName =
        validateLastName(lastNameController.text) == null;
    final isValideteUsername =
        validateUserName(userNameController.text) == null;
    final isValideteIdcard = validateIdCard(idCardController.text) == null;
    final isValideteGender = validateGender(genderController.text) == null;
    final isValideteDateOfBirth =
        validateDateOfBirth(dateOfBirthController.text) == null;
    final isValideteAddress = validateAddress(addressController.text) == null;
    final isValideteLevel = validateLevel(levelController.text) == null;
    final isValideteYear = validateYear(yearController.text) == null;
    final isValideteMajor = validateMajor(majorController.text) == null;
    final isValidetePhoneNumber =
        validatePhoneNumber(phoneNumberController.text) == null;
    final isValideteParenPhone =
        validateParentPhoneNumber(parentPhoneNumberController.text) == null;
    final isValideteProfile = validateProfile(profileController.text) == null;
    final isValidetePassword =
        validatePassword(passwordController.text) == null;
    final isValidetePasswordConfirm =
        validatePasswordConfirm(passwordConfirmeController.text) == null;
    final isValideteCheckPass =
        validatePasswordMatch(
          passwordController.text,
          passwordConfirmeController.text,
        ) ==
        null;

    return isValideteFirstName &&
        isValideteLastName &&
        isValideteUsername &&
        isValideteIdcard &&
        isValideteDateOfBirth &&
        isValideteGender &&
        isValideteAddress &&
        isValideteLevel &&
        isValideteYear &&
        isValideteMajor &&
        isValidetePhoneNumber &&
        isValideteParenPhone &&
        isValideteProfile &&
        isValidetePassword &&
        isValidetePasswordConfirm &&
        isValideteCheckPass;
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
      final res = await authProvider.register(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        userName: userNameController.text,
        idCard: idCardController.text,
        phoneNumber: phoneNumberController.text,
        phoneParent: parentPhoneNumberController.text,
        dateOfBirth: dateOfBirthController.text,
        gender: genderController.text,
        address: addressController.text,
        level: levelController.text,
        year: yearController.text,
        major: majorController.text,
        password: passwordController.text,
        passwordConfirmation: passwordConfirmeController.text,
        image: File(profileController.text),
      );

      if (res.statusCode == 422) {
        idCardError.value = res.data['errors']['id_card'][0] ?? '';
        phoneNumberError.value = res.data['errors']['phone_number'][0] ?? '';
      } else if (res.statusCode == 201) {
        Get.snackbar(
          'Success',
          res.data['message'],
          backgroundColor: AppColors.greenDark,
          colorText: Colors.white,
        );
        Get.offAllNamed(Routes.LOGIN);
      } else {
        Get.snackbar(
          'Error',
          res.data['message'],
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // print(e);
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
}
