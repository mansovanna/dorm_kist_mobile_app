// ignore_for_file: avoid_print, unnecessary_overrides

import 'dart:convert';
import 'dart:io';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/user_model.dart';
import 'package:app_school_dorm/app/data/providers/user_info_provider.dart';
import 'package:app_school_dorm/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InfosController extends GetxController {
  final homeController = Get.find<HomeController>();
  final UserInfoProvider _userInfoProvider = UserInfoProvider();

  // -------------------------------------------------------------------
  // Text controllers
  // -------------------------------------------------------------------
  final idCardController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final genderController = TextEditingController();
  final addressController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final parentPhoneController = TextEditingController();
  final majorController = TextEditingController();
  final levelController = TextEditingController();
  final yearController = TextEditingController();
  final bioController = TextEditingController();

  Rxn<UserModel> currenUser = Rxn<UserModel>();
  final uploadProgress = 0.0.obs;
  // -------------------------------------------------------------------
  // Per-field error state (reactive) — mirrors the idCardError pattern
  // -------------------------------------------------------------------
  final idCardError = ''.obs;
  final firstNameError = ''.obs;
  final lastNameError = ''.obs;
  final userNameError = ''.obs;
  final emailError = ''.obs;
  final dateOfBirthError = ''.obs;
  final genderError = ''.obs;
  final addressError = ''.obs;
  final phoneNumberError = ''.obs;
  final parentPhoneError = ''.obs;
  final majorError = ''.obs;
  final yearError = ''.obs;
  final bioError = ''.obs;

  final formKey = GlobalKey<FormState>();

  final ImagePicker _picker = ImagePicker();
  final Rx<File?> profileImage = Rx<File?>(null);
  final isLoading = false.obs;

  /// True as soon as ANY field (or the picked photo) differs from the
  /// values the form was loaded with. The Save button is bound to this.
  final RxBool hasChanges = false.obs;

  // Snapshot of original values, captured once in onInit, used to detect
  // whether the user has actually changed anything.
  final Map<String, String> _original = {};

  List<TextEditingController> get _allControllers => [
    idCardController,
    firstNameController,
    lastNameController,
    userNameController,
    emailController,
    dateOfBirthController,
    genderController,
    addressController,
    phoneNumberController,
    parentPhoneController,
    majorController,
    levelController,
    yearController,
    bioController,
  ];

  @override
  void onInit() {
    super.onInit();

    idCardController.text = homeController.currenUser.value!.info!.idCard
        .toString();
    firstNameController.text = homeController.currenUser.value!.firstName
        .toString();
    lastNameController.text = homeController.currenUser.value!.lastName
        .toString();
    userNameController.text = homeController.currenUser.value!.userName
        .toString();
    emailController.text = homeController.currenUser.value!.email.toString();
    dateOfBirthController.text = homeController
        .currenUser
        .value!
        .info!
        .dateOfBirth
        .toString();
    genderController.text = homeController.currenUser.value!.gender.toString();
    addressController.text = homeController.currenUser.value!.info!.address
        .toString();
    phoneNumberController.text = homeController.currenUser.value!.phoneNumber
        .toString();
    parentPhoneController.text = homeController
        .currenUser
        .value!
        .info!
        .phoneParent
        .toString();
    majorController.text = homeController.currenUser.value!.info!.major
        .toString();
    levelController.text = homeController.currenUser.value!.info!.level
        .toString();
    yearController.text = homeController.currenUser.value!.info!.year
        .toString();
    bioController.text = homeController.currenUser.value!.bio.toString();

    // Snapshot the "clean" values AFTER prefilling, so hasChanges only
    // flips once the user actually edits something.
    _original.addAll({
      'idCard': idCardController.text,
      'firstName': firstNameController.text,
      'lastName': lastNameController.text,
      'userName': userNameController.text,
      'email': emailController.text,
      'dateOfBirth': dateOfBirthController.text,
      'gender': genderController.text,
      'address': addressController.text,
      'phoneNumber': phoneNumberController.text,
      'parentPhone': parentPhoneController.text,
      'major': majorController.text,
      'level': levelController.text,
      'year': yearController.text,
      'bio': bioController.text,
    });

    for (final c in _allControllers) {
      c.addListener(_onFieldEdited);
    }
    profileImage.listen((_) => _recomputeHasChanges());
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    for (final c in _allControllers) {
      c.removeListener(_onFieldEdited);
      c.dispose();
    }
    super.onClose();
  }

  // -------------------------------------------------------------------
  // Change detection
  // -------------------------------------------------------------------
  void _onFieldEdited() {
    _recomputeHasChanges();
  }

  void _recomputeHasChanges() {
    final changed =
        idCardController.text != _original['idCard'] ||
        firstNameController.text != _original['firstName'] ||
        lastNameController.text != _original['lastName'] ||
        userNameController.text != _original['userName'] ||
        emailController.text != _original['email'] ||
        dateOfBirthController.text != _original['dateOfBirth'] ||
        genderController.text != _original['gender'] ||
        addressController.text != _original['address'] ||
        phoneNumberController.text != _original['phoneNumber'] ||
        parentPhoneController.text != _original['parentPhone'] ||
        majorController.text != _original['major'] ||
        levelController.text != _original['level'] ||
        yearController.text != _original['year'] ||
        bioController.text != _original['bio'] ||
        profileImage.value != null;

    if (hasChanges.value != changed) {
      hasChanges.value = changed;
    }
  }

  /// Call this after a successful save so the button goes back to
  /// "disabled" until the user changes something new.
  void resetChangeTracking() {
    _original['idCard'] = idCardController.text;
    _original['firstName'] = firstNameController.text;
    _original['lastName'] = lastNameController.text;
    _original['userName'] = userNameController.text;
    _original['email'] = emailController.text;
    _original['dateOfBirth'] = dateOfBirthController.text;
    _original['gender'] = genderController.text;
    _original['address'] = addressController.text;
    _original['phoneNumber'] = phoneNumberController.text;
    _original['parentPhone'] = parentPhoneController.text;
    _original['major'] = majorController.text;
    _original['level'] = levelController.text;
    _original['year'] = yearController.text;
    _original['bio'] = bioController.text;
    profileImage.value = null;
    hasChanges.value = false;
  }

  // -------------------------------------------------------------------
  // Validation
  // -------------------------------------------------------------------
  static final RegExp _emailRegex = RegExp(
    r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$',
  );
  static final RegExp _phoneRegex = RegExp(r'^[0-9]{8,10}$');

  bool validateIdCard(String v) {
    if (v.trim().isEmpty) {
      idCardError.value = 'សូមបំពេញលេខសម្គាល់និស្សិត';
      return false;
    }
    idCardError.value = '';
    return true;
  }

  bool validateFirstName(String v) {
    if (v.trim().isEmpty) {
      firstNameError.value = 'សូមបំពេញនាមត្រកូល';
      return false;
    }
    firstNameError.value = '';
    return true;
  }

  bool validateLastName(String v) {
    if (v.trim().isEmpty) {
      lastNameError.value = 'សូមបំពេញនាមខ្លួន';
      return false;
    }
    lastNameError.value = '';
    return true;
  }

  bool validateUserName(String v) {
    if (v.trim().isEmpty) {
      userNameError.value = 'សូមបំពេញឈ្មោះជាអក្សរឡាតាំង';
      return false;
    }
    userNameError.value = '';
    return true;
  }

  bool validateEmail(String v) {
    if (v.trim().isEmpty) {
      emailError.value = 'សូមបំពេញអ៊ីមែល';
      return false;
    }
    if (!_emailRegex.hasMatch(v.trim())) {
      emailError.value = 'អ៊ីមែលមិនត្រឹមត្រូវ';
      return false;
    }
    emailError.value = '';
    return true;
  }

  bool validateDateOfBirth(String v) {
    if (v.trim().isEmpty) {
      dateOfBirthError.value = 'សូមជ្រើសរើសថ្ងៃខែឆ្នាំកំណើត';
      return false;
    }
    dateOfBirthError.value = '';
    return true;
  }

  bool validateGender(String v) {
    if (v.trim().isEmpty) {
      genderError.value = 'សូមជ្រើសរើសភេទ';
      return false;
    }
    genderError.value = '';
    return true;
  }

  bool validateAddress(String v) {
    if (v.trim().isEmpty) {
      addressError.value = 'សូមបំពេញអាសយដ្ឋាន';
      return false;
    }
    addressError.value = '';
    return true;
  }

  bool validatePhoneNumber(String v) {
    final digitsOnly = v.replaceAll(RegExp(r'\s'), '');
    if (digitsOnly.isEmpty) {
      phoneNumberError.value = 'សូមបំពេញលេខទូរស័ព្ទ';
      return false;
    }
    if (!_phoneRegex.hasMatch(digitsOnly)) {
      phoneNumberError.value = 'លេខទូរស័ព្ទមិនត្រឹមត្រូវ';
      return false;
    }
    phoneNumberError.value = '';
    return true;
  }

  bool validateParentPhone(String v) {
    final digitsOnly = v.replaceAll(RegExp(r'\s'), '');
    if (digitsOnly.isEmpty) {
      parentPhoneError.value = 'សូមបំពេញលេខទូរស័ព្ទអាណាព្យាបាល';
      return false;
    }
    if (!_phoneRegex.hasMatch(digitsOnly)) {
      parentPhoneError.value = 'លេខទូរស័ព្ទមិនត្រឹមត្រូវ';
      return false;
    }
    parentPhoneError.value = '';
    return true;
  }

  bool validateMajor(String v) {
    if (v.trim().isEmpty) {
      majorError.value = 'សូមបំពេញជំនាញ';
      return false;
    }
    majorError.value = '';
    return true;
  }

  bool validateYear(String v) {
    if (v.trim().isEmpty) {
      yearError.value = 'សូមបំពេញឆ្នាំសិក្សា';
      return false;
    }
    yearError.value = '';
    return true;
  }

  bool validateBio(String v) {
    if (v.trim().isEmpty) {
      bioError.value = 'សូមបំពេញការពណ៌នា';
      return false;
    }
    bioError.value = '';
    return true;
  }

  /// Runs every field validator. Returns true only if ALL fields pass.
  bool validateForm() {
    // Use `&` (not `&&`) intentionally-equivalent bitwise-style chain
    // replaced by explicit calls so EVERY validator runs and every
    // relevant error message gets populated (not just the first failure).
    final results = <bool>[
      validateIdCard(idCardController.text),
      validateFirstName(firstNameController.text),
      validateLastName(lastNameController.text),
      validateUserName(userNameController.text),
      validateDateOfBirth(dateOfBirthController.text),
      validateGender(genderController.text),
      validateEmail(emailController.text),
      validateAddress(addressController.text),
      validatePhoneNumber(phoneNumberController.text),
      validateParentPhone(parentPhoneController.text),
      validateMajor(majorController.text),
      validateYear(yearController.text),
      validateBio(bioController.text),
    ];
    return results.every((isValid) => isValid);
  }

  // -------------------------------------------------------------------
  // Image picking
  // -------------------------------------------------------------------
  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1024,
      );
      if (picked != null) {
        profileImage.value = File(picked.path);
      }
    } catch (e) {
      Get.snackbar(
        'មានបញ្ហា',
        'មិនអាចជ្រើសរើសរូបភាពបានទេ សូមព្យាយាមម្ដងទៀត',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // -------------------------------------------------------------------
  // Submit
  // -------------------------------------------------------------------
  Future<void> submitForm() async {
    // Guard 1: nothing to save.
    if (!hasChanges.value) return;
    uploadProgress.value = 0.0;

    // Guard 2: all fields must be valid.
    final isValid = validateForm();
    if (!isValid) return;

    isLoading.value = true;
    try {
      final res = await _userInfoProvider.updateProfileInfo(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        userName: userNameController.text,
        phoneNumber: phoneNumberController.text,
        gender: genderController.text,
        idCard: idCardController.text,
        phoneParent: parentPhoneController.text,
        dateOfBirth: dateOfBirthController.text,
        major: majorController.text,
        level: levelController.text,
        year: yearController.text,
        address: addressController.text,
        email: emailController.text,
        image: profileImage.value,
        bio: bioController.text,
        progress: (count, total) {
          // final percent = (count / total * 100).toStringAsFixed(0);
          uploadProgress.value = count / total;
          // print('$percent% uploaded');
        },
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        // print(res);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', jsonEncode(res.data));

        Get.snackbar(
          'ជោគជ័យ',
          'បានធ្វើបច្ចុប្បន្នភាពប្រវត្តិរូបដោយជោគជ័យ',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.successDark2Color,
          colorText: Colors.white,
        );
        // homeController.getProfile();
        resetChangeTracking();
      } else {
        Get.snackbar(
          'មានបញ្ហា',
          res.data,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'មានបញ្ហា',
        'មិនអាចរក្សាទុកបានទេ សូមព្យាយាមម្ដងទៀត',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      // print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
