import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/constant/app_images.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Login Account",
                          textAlign: TextAlign.left,
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.successDark2Color,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Please enter your information below",
                          textAlign: TextAlign.left,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.grey.shade400,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Obx(
                          () => PickTextField(
                            controller: controller.loginController,
                            label: 'ID Card',
                            hintText: 'Enter your id card',
                            errorText: controller.loginError.value,
                            onChanged: (value) =>
                                controller.validatePassword(value),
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
                        ),

                        //------------------
                        const SizedBox(height: 10),
                        Obx(
                          () => PickTextField(
                            controller: controller.passwordController,
                            label: 'Password',
                            hintText: 'Enter your password',
                            isShowPass: !controller.isShowPass.value,
                            errorText: controller.passError.value,
                            onChanged: (value) =>
                                controller.validateLogin(value),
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
                        ),

                        const SizedBox(height: 30),
                        Obx(
                          () => Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: controller.isLoading.value
                                      ? null
                                      : () => controller.submitForm(),

                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                    backgroundColor:
                                        AppColors.successDark2Color,
                                  ),
                                  child: !controller.isLoading.value
                                      ? Text(
                                          'Login',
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
                                                color:
                                                    AppColors.successDark2Color,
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
                            ],
                          ),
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
                              'Don`t have an account?',
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade500,
                              ),
                            ),
                            const SizedBox(width: 10),
                            InkWell(
                              onTap: () {
                                Get.toNamed(Routes.SIGNUP);
                              },
                              child: Text(
                                'Register',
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
          ],
        ),
      ),
    );
  }
}
