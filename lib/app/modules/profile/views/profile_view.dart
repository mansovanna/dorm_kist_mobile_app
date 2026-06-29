// ignore_for_file: no_leading_underscores_for_local_identifiers, strict_top_level_inference

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/constant/app_images.dart';
import 'package:app_school_dorm/app/modules/signup/views/signup_view.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_elevated_button/gradient_elevated_button.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  ProfileView({super.key});

  final controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ប្រវត្តិរូប',
          style: GoogleFonts.kantumruyPro(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              _buildCardProfile(
                size: size,
                name: "Sovanna Man",
                idCard: "ksit-001",
                phoneNumber: '096 900 9524',
                image: AppImages.profile,
              ),
              // ----------------------------------------
              const SizedBox(height: 15),
              _buildGeneralCard(size: size),
              // ------------------------------
              const SizedBox(height: 15),
              _buildPreferencesCard(context, size: size),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreferencesCard(BuildContext context, {required size}) {
    // Block Update password
    Future _openDailog() => showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 15.0,
          vertical: 15.0,
        ),
        titlePadding: EdgeInsets.all(0),

        title: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.successDark2Color,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់​",
                    style: GoogleFonts.kantumruyPro(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
          side: BorderSide(width: 1, color: AppColors.successDark2Color),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            child: Row(
              children: [
                Expanded(
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(
                          () => PickTextField(
                            controller: controller.password_old,
                            label: "លេខសម្ងាត់ចាស់",
                            hintText: '**************',
                            errorText: controller.passwordOldError.value,
                            onChanged: controller.validatePasswordOld,
                            isShowPass: controller.isShowPass.value,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.string(
                                AppIconsSvg.lockIconFile,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            suffix: SizedBox(
                              width: 25,
                              height: 25,
                              child: TextButton(
                                onPressed: () {
                                  controller.isShowPass.value =
                                      !controller.isShowPass.value;
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.all(0),
                                  elevation: 0,
                                  disabledBackgroundColor: Colors.amber,
                                ),
                                child: Center(
                                  child: SvgPicture.string(
                                    controller.isShowPass.value
                                        ? AppIconsSvg.viewIcon
                                        : AppIconsSvg.viewOffIcon,
                                    colorFilter: ColorFilter.mode(
                                      controller.isShowPass.value
                                          ? AppColors.successDark2Color
                                          : AppColors.danger,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Obx(
                          () => PickTextField(
                            controller: controller.password,
                            label: "លេខសម្ងាត់ថ្មី",
                            hintText: '**************',
                            errorText: controller.passwordError.value,
                            onChanged: controller.validatePassword,
                            isShowPass: controller.isShowPass.value,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.string(
                                AppIconsSvg.lockIconFile,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            suffix: SizedBox(
                              width: 25,
                              height: 25,
                              child: TextButton(
                                onPressed: () {
                                  controller.isShowPass.value =
                                      !controller.isShowPass.value;
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.all(0),
                                  elevation: 0,
                                  disabledBackgroundColor: Colors.amber,
                                ),
                                child: Center(
                                  child: SvgPicture.string(
                                    controller.isShowPass.value
                                        ? AppIconsSvg.viewIcon
                                        : AppIconsSvg.viewOffIcon,
                                    colorFilter: ColorFilter.mode(
                                      controller.isShowPass.value
                                          ? AppColors.successDark2Color
                                          : AppColors.danger,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 5),
                        Obx(
                          () => PickTextField(
                            controller: controller.password_confirm,
                            label: "បញ្ជាក់លេខសម្ងាត់",
                            hintText: '**************',
                            errorText: controller.passwordConfirmError.value,
                            onChanged: controller.validatePasswordConfirm,
                            isShowPass: controller.isShowPass.value,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.string(
                                AppIconsSvg.lockIconFile,
                                colorFilter: ColorFilter.mode(
                                  AppColors.successDark2Color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            suffix: SizedBox(
                              width: 25,
                              height: 25,
                              child: TextButton(
                                onPressed: () {
                                  controller.isShowPass.value =
                                      !controller.isShowPass.value;
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.all(0),
                                  elevation: 0,
                                  disabledBackgroundColor: Colors.amber,
                                ),
                                child: Center(
                                  child: SvgPicture.string(
                                    controller.isShowPass.value
                                        ? AppIconsSvg.viewIcon
                                        : AppIconsSvg.viewOffIcon,
                                    colorFilter: ColorFilter.mode(
                                      controller.isShowPass.value
                                          ? AppColors.successDark2Color
                                          : AppColors.danger,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: AppColors.danger,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              controller.submitForm();
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: AppColors.successDark2Color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
            child: Text(
              'Save',
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
    // End Block Update password

    // Block Alert ask logout
    Future _openLogout() => showDialog(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 15.0,
          vertical: 15.0,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30),
          side: BorderSide(width: 1, color: AppColors.successDark2Color),
        ),
        backgroundColor: Colors.white,
        titlePadding: EdgeInsets.all(0),
        content: SizedBox(
          width: size.width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: Alignment.center, // Center of the circle
                    radius: 0.9,
                    colors: [
                      const Color.fromARGB(255, 255, 124, 124),
                      const Color.fromARGB(255, 255, 81, 69),
                    ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: SvgPicture.string(
                    AppIconsSvg.logoutIcon,
                    colorFilter: ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "តើអ្នកចង់ចាកចេញពីគណនីមែនទេ?",
                style: GoogleFonts.kantumruyPro(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: AppColors.danger,
                ),
              ),

              Text(
                "អ្នកនឹងត្រូវបានផ្ញើទៅទំព័របង្ហាញដូច្នេះម្តងទៀត?",
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: AppColors.successDark2Color,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: size.width,
                decoration: BoxDecoration(
                  color: AppColors.bgLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Get.back();
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.all(10),
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            "បោះបង់",
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.successDark2Color,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),

                      Expanded(
                        child: GradientElevatedButton(
                          onPressed: () {
                            controller.logout();
                          },

                          style: GradientElevatedButton.styleFrom(
                            padding: EdgeInsets.all(10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                            ),
                            backgroundGradient: const LinearGradient(
                              colors: [
                                Color.fromARGB(255, 255, 124, 124),
                                Color.fromARGB(255, 255, 81, 69),
                              ],
                              begin: Alignment.centerRight,
                              end: Alignment.centerLeft,
                            ),

                            iconColor: Colors.white,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                            "បាទ​ ចាកចេញ",
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    // End Block Alert ask logout

    return Container(
      width: size.width,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(
                  "Preferences",
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // Block Annoument control payment
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.warningColor.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.usersIcons,
                      colorFilter: ColorFilter.mode(
                        AppColors.warningColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "បិទការជូនសារបញ្ចាក់ការបង់ប្រាក់",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "មុខងារបិទការជូនសារបញ្ចាក់ការបង់ប្រាក់ ដើម្បីជៀសវាងការរំខានសម្រាប់អ្នក",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                trailing: Obx(
                  () => Switch(
                    value: controller.isSwitchedOn.value,
                    activeThumbColor: Colors.white,
                    activeTrackColor: Colors.green,
                    inactiveThumbColor: Colors.grey,
                    inactiveTrackColor: Colors.white,
                    autofocus: true,
                    onChanged: (value) {
                      controller.toggleSwitch(value);
                    },
                  ),
                ),
              ),

              // Block Change Password
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  // Show Dailog
                  _openDailog();
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.lockIconFile,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់ ដើម្បីរក្សាសុវត្ថិភាព",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ),

              // Block Logout
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  _openLogout();
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.danger.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.logoutIcon,
                      colorFilter: ColorFilter.mode(
                        AppColors.danger,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "ចាកចេញពីគណនី",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.danger,
                  ),
                ),
                subtitle: Text(
                  "ចាកចេញពីគណនី (ឈប់ប្រើប្រាស់គណនីបណ្ដុះអាសន្ដ)",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 12,
                    color: AppColors.danger,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGeneralCard({required size}) {
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(
                  "General",
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // Block Staff
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  Get.toNamed(Routes.STAFFS);
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.usersIcons,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "បុគ្កលិកគ្រប់គ្រងអន្តេវាសិកដ្ឋាន",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "អ្នកប្រើប្រាស់អាចមើលអំពីបុគ្គលិកគ្រប់គ្រងអន្តេវាសិកដ្ឋាន",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                trailing: Icon(Icons.chevron_right),
              ),

              // Block Announcement
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  Get.toNamed(Routes.ANNOUNCEMENT);
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.announcementIconOutlone,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "សេចក្ដីជូនដំណឹង",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "អ្នកប្រើប្រាស់អាចមើលអំពីការជូនដំណឹងផ្សេងៗពីសំណាក់អ្នកគ្រងគ្រងអន្តេវាសិកដ្ឋាន",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                trailing: Icon(Icons.chevron_right),
              ),

              // Block Leave
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  Get.toNamed(Routes.HISTORY_LEAVES);
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.documentFille,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "ប្រវត្តិស្នើរសុំអនុញ្ញាតច្បាប់",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "អ្នកប្រើប្រាស់អាចមើលអំពីប្រវត្តិស្នាក់នៅក្នុងអន្ដេវាសិកដ្ឋាន",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                trailing: Icon(Icons.chevron_right),
              ),

              // Block Plicy
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  Get.toNamed(Routes.POLICY);
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.policyIconFille,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "បទបញ្ជារផ្ទៃក្នុងសម្រាប់ស្នាក់នៅ",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "អ្នកប្រើប្រាស់អាចមើលអំពីបទបញ្ជារផ្ទៃក្នុងសម្រាប់ស្នាក់នៅ",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
                trailing: Icon(Icons.chevron_right),
              ),

              // Block Payment -------------------
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  Get.toNamed(Routes.HISTORY_PAYMENT);
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.monyIconOutline,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "ប្រវត្តិបង់ថ្លៃស្នាក់នៅ",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "អ្នកប្រើប្រាស់អាចមើលអំពីប្រវត្តិនៃការស្នាក់នៅក្នុងអន្ដេវាសិកដ្ឋាន",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
                trailing: Icon(Icons.chevron_right),
              ),
              // End Block Payment -------------------
              // Block Edit Profile
              Divider(color: AppColors.bgLight, height: 0),
              ListTile(
                onTap: () {
                  Get.toNamed(Routes.INFOS);
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.string(
                      AppIconsSvg.editorIconOutline,
                      colorFilter: ColorFilter.mode(
                        AppColors.successDark2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  "កែប្រែប្រវត្តិរូបរបស់ខ្ញុំ",
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "អ្នកប្រើប្រាស់អាចមើលអំពីប្រវត្តិរូប និងធ្វើបច្ចុប្បន្នភាពនៃប្រវត្តិរូបផ្ទាល់ខ្លួន",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardProfile({
    required size,
    String? image,
    required String name,
    required String idCard,
    required String phoneNumber,
  }) {
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                if (image != null)
                  CircleAvatar(
                    radius: size.width * 0.12,
                    backgroundColor: AppColors.successDark2Color,
                    child: CircleAvatar(
                      radius: size.width * 0.11,
                      backgroundColor: Colors.white,
                      child: CachedNetworkImage(
                        imageUrl: image,
                        imageBuilder: (context, imageProvider) => Container(
                          width: size.width * 0.2,
                          height: size.width * 0.2,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        placeholder: (context, url) =>
                            LoadingAnimationWidget.inkDrop(
                              color: AppColors.successDark2Color,
                              size: 20,
                            ),
                        errorWidget: (context, url, error) => CircleAvatar(
                          radius: size.width * 0.12,
                          backgroundColor: Colors.white,
                          child: const Icon(
                            Icons.error,
                            color: AppColors.danger,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  CircleAvatar(
                    backgroundColor: AppColors.successDark2Color,
                    radius: size.width * 0.12,
                    child: Padding(
                      padding: const EdgeInsets.all(0.5),
                      child: CircleAvatar(
                        radius: size.width * 0.11,
                        backgroundColor: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: ProfilePicture(
                            name: name,
                            radius: size.width,
                            fontsize: 40,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Block Text
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.hanuman(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        color: AppColors.successDark2Color,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        SvgPicture.string(
                          AppIconsSvg.idCardIcon,
                          width: 18,
                          height: 18,
                          colorFilter: ColorFilter.mode(
                            AppColors.successDark2Color,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          idCard.toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.successDark2Color,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        SvgPicture.string(
                          AppIconsSvg.callIcon,
                          width: 18,
                          height: 18,
                          colorFilter: ColorFilter.mode(
                            AppColors.successDark2Color,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          phoneNumber.toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.successDark2Color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Dailog
  // Widget _buildDialogChangePassword (){
  //   return DiagnosticsNode.message(message)
  // }
}
