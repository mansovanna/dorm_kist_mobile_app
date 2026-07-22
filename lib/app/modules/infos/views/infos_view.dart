import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/pick_date_field%20.dart';
import 'package:app_school_dorm/app/utils/pick_select_option_text_field.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';
import 'package:app_school_dorm/app/utils/text_area_field.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/infos_controller.dart';

class InfosView extends GetView<InfosController> {
  InfosView({super.key});

  @override
  final controller = Get.put(InfosController());

  static const Color bgSoft = Color(0xFFF3F6F5);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final Color base = AppColors.successDark2Color;
    final Color baseDark = HSLColor.fromColor(base)
        .withLightness(
          (HSLColor.fromColor(base).lightness - 0.12).clamp(0.0, 1.0),
        )
        .toColor();
    final Color baseLight = HSLColor.fromColor(base)
        .withLightness(
          (HSLColor.fromColor(base).lightness + 0.08).clamp(0.0, 1.0),
        )
        .toColor();

    return Scaffold(
      backgroundColor: bgSoft,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text(
          'ប្រវត្តិរូបរបស់ខ្ញុំ',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(
              context: context,
              size: size,
              base: base,
              baseDark: baseDark,
              baseLight: baseLight,
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 30),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    _buildSectionCard(
                      title: 'ព័ត៌មានផ្ទាល់ខ្លួន',
                      icon: Icons.badge_outlined,
                      base: base,
                      children: [
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.idCardController,
                            label: 'លេខសម្គាល់និស្សិត',
                            errorText: controller.idCardError.value,
                            onChanged: controller.validateIdCard,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.firstNameController,
                            label: 'នាមត្រកូល',
                            errorText: controller.firstNameError.value,
                            onChanged: controller.validateFirstName,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.lastNameController,
                            label: 'នាមខ្លួន',
                            errorText: controller.lastNameError.value,
                            onChanged: controller.validateLastName,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.userNameController,
                            label: 'អក្សរឡាតាំង',
                            hintText: 'ឈ្មោះជាអក្សរឡាតាំង',
                            errorText: controller.userNameError.value,
                            onChanged: controller.validateUserName,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickDateField(
                            controller: controller.dateOfBirthController,
                            label: 'ថ្ងៃខែឆ្នាំកំណើត',
                            errorText: controller.dateOfBirthError.value,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickSelectOptionTextField(
                            controller: controller.genderController,
                            label: "ភេទ",
                            items: const ['male', 'female'],
                            errorText: controller.genderError.value,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    _buildSectionCard(
                      title: 'ព័ត៌មានទំនាក់ទំនង',
                      icon: Icons.contact_phone_outlined,
                      base: base,
                      children: [
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.emailController,
                            label: 'អ៊ីមែល',
                            errorText: controller.emailError.value,
                            onChanged: controller.validateEmail,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.phoneNumberController,
                            label: 'លេខទូរស័ព្ទ',
                            errorText: controller.phoneNumberError.value,
                            onChanged: controller.validatePhoneNumber,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.parentPhoneController,
                            label: 'លេខទូរស័ព្ទអាណាព្យបាល',
                            errorText: controller.parentPhoneError.value,
                            onChanged: controller.validateParentPhone,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => TextAreaField(
                            controller: controller.addressController,
                            label: 'អាសយដ្ឋាន',
                            errorText: controller.addressError.value,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    _buildSectionCard(
                      title: 'ព័ត៌មានសិក្សា',
                      icon: Icons.school_outlined,
                      base: base,
                      children: [
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.majorController,
                            label: 'ជំនាញ',
                            errorText: controller.majorError.value,
                            onChanged: controller.validateMajor,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => PickTextField(
                            isRequired: true,
                            controller: controller.yearController,
                            label: 'ឆ្នាំសិក្សា',
                            errorText: controller.yearError.value,
                            onChanged: controller.validateYear,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => TextAreaField(
                            controller: controller.bioController,
                            label: 'ការពណ៌នា',
                            isRequired: true,
                            errorText: controller.bioError.value,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    _buildSaveButton(base: base, baseDark: baseDark),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Header: gradient background + overlapping photo-upload card
  // ---------------------------------------------------------------------
  Widget _buildHeader({
    required BuildContext context,
    required size,
    required Color base,
    required Color baseDark,
    required Color baseLight,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 190,
          width: size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [baseLight, base, baseDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(28),
              bottomRight: Radius.circular(28),
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -30,
                right: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.06),
                  ),
                ),
              ),
              Positioned(
                bottom: -40,
                left: -30,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.05),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 120, left: 15, right: 15),
          child: Container(
            width: size.width,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: base.withValues(alpha: 0.15),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  _buildPhotoPicker(context: context, base: base),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "អា ម៉ី",
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1E2A28),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildInfoPill(
                          icon: Icons.badge,
                          text: "KIST-001",
                          color: base,
                        ),
                        const SizedBox(height: 6),
                        _buildInfoPill(
                          icon: Icons.call,
                          text: "096 900 9524",
                          color: base,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoPicker({
    required BuildContext context,
    required Color base,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Obx(() {
          final pickedFile = controller.profileImage.value;
          return DottedBorder(
            options: CircularDottedBorderOptions(
              color: base.withValues(alpha: 0.5),
              strokeWidth: 1.6,
              dashPattern: const [6, 4],
              padding: const EdgeInsets.all(3),
            ),
            child: ClipOval(
              child: Container(
                width: 78,
                height: 78,
                color: base.withValues(alpha: 0.06),
                child: pickedFile != null
                    ? Image.file(pickedFile, fit: BoxFit.cover)
                    : CachedNetworkImage(
                        imageUrl: (() {
                          final profilePhotoUrl = controller
                              .homeController
                              .currenUser
                              .value
                              ?.profilePhotoUrl;
                          return (profilePhotoUrl != null &&
                                  profilePhotoUrl.isNotEmpty)
                              ? profilePhotoUrl
                              : "http://via.placeholder.com/350x150";
                        })(),
                        fit: BoxFit.cover,
                        progressIndicatorBuilder: (context, url, progress) =>
                            Center(
                              child: CircularProgressIndicator(
                                value: progress.progress,
                                strokeWidth: 2,
                                color: base,
                              ),
                            ),
                        errorWidget: (context, url, error) => Center(
                          child: Text(
                            "4x6\nPhoto",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: base,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          );
        }),
        Positioned(
          bottom: -2,
          right: -2,
          child: GestureDetector(
            onTap: () => _showImageSourceSheet(context, base),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: base,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: base.withOpacity(0.4),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.camera_alt_rounded,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // Bottom sheet: choose Camera or Gallery
  // ---------------------------------------------------------------------
  void _showImageSourceSheet(BuildContext context, Color base) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                Text(
                  'ជ្រើសរើសរូបភាព',
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E2A28),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: _buildImageSourceOption(
                        icon: Icons.photo_camera_rounded,
                        label: 'ថតរូប',
                        base: base,
                        onTap: () {
                          Navigator.pop(sheetContext);
                          controller.pickImage(ImageSource.camera);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildImageSourceOption(
                        icon: Icons.photo_library_rounded,
                        label: 'វិចិត្រសាល',
                        base: base,
                        onTap: () {
                          Navigator.pop(sheetContext);
                          controller.pickImage(ImageSource.gallery);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageSourceOption({
    required IconData icon,
    required String label,
    required Color base,
    required VoidCallback onTap,
  }) {
    return Material(
      color: base.withOpacity(0.06),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: base.withOpacity(0.15)),
          ),
          child: Column(
            children: [
              Icon(icon, color: base, size: 26),
              const SizedBox(height: 8),
              Text(
                label,
                style: GoogleFonts.kantumruyPro(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: base,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoPill({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Section card wrapper for grouped form fields
  // ---------------------------------------------------------------------
  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color base,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: base.withOpacity(0.1),
                  ),
                  child: Icon(icon, size: 17, color: base),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E2A28),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Divider(color: Colors.grey.shade100, height: 24),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton({required Color base, required Color baseDark}) {
    return Obx(() {
      final bool enabled =
          controller.hasChanges.value && !controller.isLoading.value;

      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: enabled
                ? [base, baseDark]
                : [Colors.grey.shade300, Colors.grey.shade400],
          ),
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: base.withValues(alpha: 0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: enabled ? controller.submitForm : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (controller.isLoading.value)
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  else
                    Icon(
                      Icons.check_circle_outline,
                      color: enabled ? Colors.white : Colors.grey.shade600,
                      size: 20,
                    ),
                  const SizedBox(width: 8),

                  Text(
                    controller.hasChanges.value
                        ? controller.isLoading.value
                              ? 'សូមរងចាំ ${(controller.uploadProgress.value * 100).toStringAsFixed(0)}%'
                              : 'រក្សាទុក'
                        : 'គ្មានការផ្លាស់ប្តូរ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: enabled ? Colors.white : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
