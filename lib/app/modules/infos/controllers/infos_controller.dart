import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfosController extends GetxController {
  final idCardController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final genderController = TextEditingController(text: 'male');
  final addressController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final parentPhoneController = TextEditingController();
  final majorController = TextEditingController();
  final levelController = TextEditingController();
  final yearController = TextEditingController();
  final bioController = TextEditingController();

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
}
