import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/constant/app_images.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/pick_date_field%20.dart';
import 'package:app_school_dorm/app/utils/pick_image_file.dart';
import 'package:app_school_dorm/app/utils/pick_select_option_text_field.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: Colors.transparent,
      ),
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 300,
                  width: size.width,
                  color: AppColors.successDark2Color,
                  child: Padding(padding: const EdgeInsets.all(20)),
                ),

                // --------------
                Positioned(
                  right: -100,
                  child: Container(
                    width: 400,
                    height: 400,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

                Positioned(
                  left: 50,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

                Positioned(
                  right: 0,
                  top: 60,
                  bottom: 0,
                  left: 0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage(AppImages.logo),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Welconet to KSIT",
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Dormitory System Management",
                        style: GoogleFonts.poppins(
                          fontSize: 18,

                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: controller.formKkey,
                    child: Obx(
                      () => Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Register Account",
                            textAlign: TextAlign.left,
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.successDark2Color,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Please fill in the information below",
                            textAlign: TextAlign.left,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey.shade400,
                            ),
                          ),
                          const SizedBox(height: 15),
                          PickTextField(
                            controller: controller.firstNameController,
                            label: 'នាមត្រកូល',
                            hintText: 'Enter your first name',
                            errorText: controller.firstNameError.value,
                            onChanged: (value) =>
                                controller.validatePassword(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.userFille,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                          PickTextField(
                            controller: controller.lastNameController,
                            label: 'នាមខ្លួន',
                            hintText: 'Enter your last name',
                            errorText: controller.lastNameError.value,
                            onChanged: (value) =>
                                controller.validateLastName(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.userFille,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          PickTextField(
                            controller: controller.userNameController,
                            label: 'ឈ្មោះជាអក្សរឡាតាំង',
                            hintText: 'Enter your User name',
                            errorText: controller.userNameError.value,
                            onChanged: (value) =>
                                controller.validateUserName(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.userFille,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                          PickTextField(
                            controller: controller.idCardController,
                            label: 'លេខសម្គាល់កាតនិស្សិត',
                            hintText: 'Enter your id card',
                            errorText: controller.idCardError.value,
                            onChanged: (value) =>
                                controller.validateIdCard(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.idCardIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),

                          // ---------------------
                          const SizedBox(height: 10),
                          PickDateField(
                            controller: controller.dateOfBirthController,
                            label: "ថ្ងៃខែឆ្នាំកំណើត",
                            errorText: controller.dateOfBirthError.value,
                            onChanged: (value) =>
                                controller.validateDateOfBirth(value),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please select date";
                              }
                              return null;
                            },
                          ),
                          // --------------------------------
                          const SizedBox(height: 10),
                          PickSelectOptionTextField(
                            controller: controller.genderController,
                            label: 'ភេទ',
                            items: ['male', 'female'],
                            errorText: controller.genderError.value,
                            onChanged: (value) =>
                                controller.validateGender(value),
                          ),
                          //------------------
                          const SizedBox(height: 10),
                          PickTextField(
                            controller: controller.addressController,
                            label: 'អាសយដ្ឋាន',
                            hintText: 'Enter your address',
                            errorText: controller.addressError.value,
                            onChanged: (value) =>
                                controller.validateAddress(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.locationIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.levelController,
                            label: 'កម្រិតថ្នាក់',
                            hintText: 'Enter your level',
                            errorText: controller.levelError.value,
                            onChanged: (value) =>
                                controller.validateLevel(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.studentIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.yearController,
                            label: 'ឆ្នាំ',
                            hintText: 'Enter your year',
                            errorText: controller.levelError.value,
                            keyboardType: TextInputType.number,
                            onChanged: (value) =>
                                controller.validateYear(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.dateIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.majorController,
                            label: 'ជំនាញ',
                            hintText: 'Enter your major',
                            errorText: controller.majorError.value,
                            onChanged: (value) =>
                                controller.validateMajor(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.studentIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.phoneNumberController,
                            label: 'លេខទូរស័ព្ទ',
                            hintText: 'Enter your phone number',
                            errorText: controller.phoneNumberError.value,
                            keyboardType: TextInputType.number,
                            onChanged: (value) =>
                                controller.validatePhoneNumber(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.callIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.parentPhoneNumberController,
                            label: 'លេខទូរស័ព្ទអាណាព្យាបាល',
                            hintText: 'Enter your paren phone number',
                            errorText: controller.parentPhoneNumberError.value,
                            keyboardType: TextInputType.number,
                            onChanged: (value) =>
                                controller.validateParentPhoneNumber(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.callIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // --------------------------------------
                          PickImageFile(
                            controller: controller.profileController,
                            label: 'រូបថត 4x6 មួយសន្លឹក ទំហំធំបំផុត 5MG',
                            hintText: "សូមជ្រើរើសរូបថត ",
                            errorText: controller.profileError.value,
                            onChanged: (value) =>
                                controller.validateProfile(value.toString()),
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty &&
                                      controller
                                          .profileError
                                          .value
                                          .isNotEmpty) {
                                return "Please select ammount";
                              }
                              return null;
                            },
                          ),

                          // End profile ------------------------------
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.passwordController,
                            label: 'Password',
                            hintText: 'Enter your password',
                            isShowPass: !controller.isShowPass.value,
                            errorText: controller.passError.value,
                            onChanged: (value) =>
                                controller.validateFirstName(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.lockIconFile,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            suffix: InkWell(
                              onTap: () {
                                controller.setPassw();
                              },
                              child: SvgPicture.string(
                                !controller.isShowPass.value
                                    ? AppIconsSvg.viewIcon
                                    : AppIconsSvg.viewOffIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          PickTextField(
                            controller: controller.passwordConfirmeController,
                            label: 'Confirm Password',
                            hintText: 'Enter your password confirm',
                            isShowPass: !controller.isShowPass.value,
                            errorText: controller.passConfirmError.value,
                            onChanged: (value) =>
                                controller.validatePasswordConfirm(value),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.string(
                                width: 20,
                                height: 20,
                                AppIconsSvg.lockIconFile,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            suffix: InkWell(
                              onTap: () {
                                controller.setPassw();
                              },
                              child: SvgPicture.string(
                                !controller.isShowPass.value
                                    ? AppIconsSvg.viewIcon
                                    : AppIconsSvg.viewOffIcon,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),
                          Row(
                            children: [
                              Expanded(
                                child: Obx(
                                  () => ElevatedButton(
                                    onPressed: () => controller.isLoading.value
                                        ? null
                                        : controller.submitForm(),

                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      backgroundColor:
                                          AppColors.successDark2Color,
                                    ),
                                    child: !controller.isLoading.value
                                        ? Text(
                                            'Register Now!',
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                            ),
                                          )
                                        : Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Loading',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors
                                                      .successDark2Color,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              LoadingAnimationWidget.staggeredDotsWave(
                                                color:
                                                    AppColors.successDark2Color,
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // ------------
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: AppColors.successDark2Color,
                                  height: 5,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Transform.rotate(
                                angle: 92,
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: AppColors.successDark2Color,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Divider(
                                  color: AppColors.successDark2Color,
                                  height: 5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Already have an account?',
                                style: GoogleFonts.poppins(
                                  color: Colors.grey.shade500,
                                ),
                              ),
                              const SizedBox(width: 10),
                              InkWell(
                                onTap: () {
                                  Get.offAllNamed(Routes.LOGIN);
                                },
                                child: Text(
                                  'Login',
                                  style: GoogleFonts.poppins(
                                    color: Colors.blueAccent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
