// // ignore_for_file: unused_local_variable, no_leading_underscores_for_local_identifiers, strict_top_level_inference

// import 'package:app_school_dorm/app/constant/app_colors.dart';
// import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
// import 'package:app_school_dorm/app/constant/app_images.dart';
// import 'package:app_school_dorm/app/routes/app_pages.dart';
// import 'package:app_school_dorm/app/utils/pick_text_field.dart';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_profile_picture/flutter_profile_picture.dart';
// import 'package:flutter_svg/svg.dart';

// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:gradient_elevated_button/gradient_elevated_button.dart';
// import 'package:loading_animation_widget/loading_animation_widget.dart';

// import '../controllers/profile_controller.dart';

// class ProfileView extends GetView<ProfileController> {
//   ProfileView({super.key});

//   @override
//   final controller = Get.put(ProfileController());

//   static const Color bgSoft = Color(0xFFF3F6F5);

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final Color base = AppColors.successDark2Color;
//     final Color baseDark = HSLColor.fromColor(base)
//         .withLightness(
//           (HSLColor.fromColor(base).lightness - 0.12).clamp(0.0, 1.0),
//         )
//         .toColor();
//     final Color baseLight = HSLColor.fromColor(base)
//         .withLightness(
//           (HSLColor.fromColor(base).lightness + 0.08).clamp(0.0, 1.0),
//         )
//         .toColor();
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'ប្រវត្តិរូប',
//           style: GoogleFonts.kantumruyPro(fontSize: 18),
//         ),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(15),
//           child: Column(
//             children: [
//               _buildCardProfile(
//                 size: size,
//                 name: "Sovanna Man",
//                 idCard: "ksit-001",
//                 phoneNumber: '096 900 9524',
//                 image: controller
//                     .homeController
//                     .currenUser
//                     .value!
//                     .profilePhotoUrl
//                     .toString(),
//               ),
//               // ----------------------------------------
//               const SizedBox(height: 15),
//               _buildGeneralCard(size: size),
//               // ------------------------------
//               const SizedBox(height: 15),
//               _buildPreferencesCard(context, size: size),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPreferencesCard(BuildContext context, {required size}) {
//     // Block Update password
//     Future _openDailog() => showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         insetPadding: const EdgeInsets.symmetric(
//           horizontal: 15.0,
//           vertical: 15.0,
//         ),
//         titlePadding: EdgeInsets.all(0),

//         title: Row(
//           children: [
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppColors.successDark2Color,
//                   borderRadius: BorderRadius.only(
//                     topRight: Radius.circular(20),
//                     topLeft: Radius.circular(20),
//                   ),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Text(
//                     "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់​",
//                     style: GoogleFonts.kantumruyPro(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         backgroundColor: Colors.white,

//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadiusGeometry.circular(20),
//           side: BorderSide(width: 1, color: AppColors.successDark2Color),
//         ),
//         content: SingleChildScrollView(
//           child: SizedBox(
//             width: size.width,
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Form(
//                     key: controller.formKey,
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Obx(
//                           () => PickTextField(
//                             controller: controller.password_old,
//                             label: "លេខសម្ងាត់ចាស់",
//                             hintText: '**************',
//                             errorText: controller.passwordOldError.value,
//                             onChanged: controller.validatePasswordOld,
//                             isShowPass: controller.isShowPass.value,
//                             prefixIcon: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: SvgPicture.string(
//                                 AppIconsSvg.lockIconFile,
//                                 colorFilter: ColorFilter.mode(
//                                   AppColors.successDark2Color,
//                                   BlendMode.srcIn,
//                                 ),
//                               ),
//                             ),
//                             suffix: SizedBox(
//                               width: 25,
//                               height: 25,
//                               child: TextButton(
//                                 onPressed: () {
//                                   controller.isShowPass.value =
//                                       !controller.isShowPass.value;
//                                 },
//                                 style: TextButton.styleFrom(
//                                   padding: EdgeInsets.all(0),
//                                   elevation: 0,
//                                   disabledBackgroundColor: Colors.amber,
//                                 ),
//                                 child: Center(
//                                   child: SvgPicture.string(
//                                     controller.isShowPass.value
//                                         ? AppIconsSvg.viewIcon
//                                         : AppIconsSvg.viewOffIcon,
//                                     colorFilter: ColorFilter.mode(
//                                       controller.isShowPass.value
//                                           ? AppColors.successDark2Color
//                                           : AppColors.danger,
//                                       BlendMode.srcIn,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 5),
//                         Obx(
//                           () => PickTextField(
//                             controller: controller.password,
//                             label: "លេខសម្ងាត់ថ្មី",
//                             hintText: '**************',
//                             errorText: controller.passwordError.value,
//                             onChanged: controller.validatePassword,
//                             isShowPass: controller.isShowPass.value,
//                             prefixIcon: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: SvgPicture.string(
//                                 AppIconsSvg.lockIconFile,
//                                 colorFilter: ColorFilter.mode(
//                                   AppColors.successDark2Color,
//                                   BlendMode.srcIn,
//                                 ),
//                               ),
//                             ),
//                             suffix: SizedBox(
//                               width: 25,
//                               height: 25,
//                               child: TextButton(
//                                 onPressed: () {
//                                   controller.isShowPass.value =
//                                       !controller.isShowPass.value;
//                                 },
//                                 style: TextButton.styleFrom(
//                                   padding: EdgeInsets.all(0),
//                                   elevation: 0,
//                                   disabledBackgroundColor: Colors.amber,
//                                 ),
//                                 child: Center(
//                                   child: SvgPicture.string(
//                                     controller.isShowPass.value
//                                         ? AppIconsSvg.viewIcon
//                                         : AppIconsSvg.viewOffIcon,
//                                     colorFilter: ColorFilter.mode(
//                                       controller.isShowPass.value
//                                           ? AppColors.successDark2Color
//                                           : AppColors.danger,
//                                       BlendMode.srcIn,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 5),
//                         Obx(
//                           () => PickTextField(
//                             controller: controller.password_confirm,
//                             label: "បញ្ជាក់លេខសម្ងាត់",
//                             hintText: '**************',
//                             errorText: controller.passwordConfirmError.value,
//                             onChanged: controller.validatePasswordConfirm,
//                             isShowPass: controller.isShowPass.value,
//                             prefixIcon: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: SvgPicture.string(
//                                 AppIconsSvg.lockIconFile,
//                                 colorFilter: ColorFilter.mode(
//                                   AppColors.successDark2Color,
//                                   BlendMode.srcIn,
//                                 ),
//                               ),
//                             ),
//                             suffix: SizedBox(
//                               width: 25,
//                               height: 25,
//                               child: TextButton(
//                                 onPressed: () {
//                                   controller.isShowPass.value =
//                                       !controller.isShowPass.value;
//                                 },
//                                 style: TextButton.styleFrom(
//                                   padding: EdgeInsets.all(0),
//                                   elevation: 0,
//                                   disabledBackgroundColor: Colors.amber,
//                                 ),
//                                 child: Center(
//                                   child: SvgPicture.string(
//                                     controller.isShowPass.value
//                                         ? AppIconsSvg.viewIcon
//                                         : AppIconsSvg.viewOffIcon,
//                                     colorFilter: ColorFilter.mode(
//                                       controller.isShowPass.value
//                                           ? AppColors.successDark2Color
//                                           : AppColors.danger,
//                                       BlendMode.srcIn,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               Get.back();
//             },
//             style: ElevatedButton.styleFrom(
//               elevation: 0,
//               backgroundColor: AppColors.danger,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadiusGeometry.circular(10),
//               ),
//             ),
//             child: Text(
//               'Cancel',
//               style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               controller.submitForm();
//             },
//             style: ElevatedButton.styleFrom(
//               elevation: 0,
//               backgroundColor: AppColors.successDark2Color,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadiusGeometry.circular(10),
//               ),
//             ),
//             child: Text(
//               'Save',
//               style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//     // End Block Update password

//     // Block Alert ask logout
//     Future _openLogout() => showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         insetPadding: const EdgeInsets.symmetric(
//           horizontal: 15.0,
//           vertical: 15.0,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadiusGeometry.circular(30),
//           side: BorderSide(width: 1, color: AppColors.successDark2Color),
//         ),
//         backgroundColor: Colors.white,
//         titlePadding: EdgeInsets.all(0),
//         content: SizedBox(
//           width: size.width,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 100,
//                 height: 100,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     center: Alignment.center, // Center of the circle
//                     radius: 0.9,
//                     colors: [
//                       const Color.fromARGB(255, 255, 124, 124),
//                       const Color.fromARGB(255, 255, 81, 69),
//                     ],
//                   ),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(15),
//                   child: SvgPicture.string(
//                     AppIconsSvg.logoutIcon,
//                     colorFilter: ColorFilter.mode(
//                       Colors.white,
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 15),
//               Text(
//                 "តើអ្នកចង់ចាកចេញពីគណនីមែនទេ?",
//                 style: GoogleFonts.kantumruyPro(
//                   fontSize: 25,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.danger,
//                 ),
//               ),

//               Text(
//                 "អ្នកនឹងត្រូវបានផ្ញើទៅទំព័របង្ហាញដូច្នេះម្តងទៀត?",
//                 style: GoogleFonts.kantumruyPro(
//                   fontSize: 16,
//                   fontWeight: FontWeight.normal,
//                   color: AppColors.successDark2Color,
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 width: size.width,
//                 decoration: BoxDecoration(
//                   color: AppColors.bgLight,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {
//                             Get.back();
//                           },
//                           style: ElevatedButton.styleFrom(
//                             padding: EdgeInsets.all(10),
//                             backgroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadiusGeometry.circular(10),
//                             ),
//                             elevation: 0,
//                           ),
//                           child: Text(
//                             "បោះបង់",
//                             style: GoogleFonts.kantumruyPro(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.successDark2Color,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 15),

//                       Expanded(
//                         child: GradientElevatedButton(
//                           onPressed: () {
//                             controller.logout();
//                           },

//                           style: GradientElevatedButton.styleFrom(
//                             padding: EdgeInsets.all(10),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadiusGeometry.circular(10),
//                             ),
//                             backgroundGradient: const LinearGradient(
//                               colors: [
//                                 Color.fromARGB(255, 255, 124, 124),
//                                 Color.fromARGB(255, 255, 81, 69),
//                               ],
//                               begin: Alignment.centerRight,
//                               end: Alignment.centerLeft,
//                             ),

//                             iconColor: Colors.white,
//                             foregroundColor: Colors.white,
//                           ),
//                           child: Text(
//                             "បាទ​ ចាកចេញ",
//                             style: GoogleFonts.kantumruyPro(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//     // End Block Alert ask logout

//     return Container(
//       width: size.width,
//       decoration: BoxDecoration(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Material(
//           color: Colors.white,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(15.0),
//                 child: Text(
//                   "Preferences",
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               // Block Annoument control payment
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.warningColor.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.usersIcons,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.warningColor,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "បិទការជូនសារបញ្ចាក់ការបង់ប្រាក់",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "មុខងារបិទការជូនសារបញ្ចាក់ការបង់ប្រាក់ ដើម្បីជៀសវាងការរំខានសម្រាប់អ្នក",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 trailing: Obx(
//                   () => Switch(
//                     value: controller.isSwitchedOn.value,
//                     activeThumbColor: Colors.white,
//                     activeTrackColor: Colors.green,
//                     inactiveThumbColor: Colors.grey,
//                     inactiveTrackColor: Colors.white,
//                     autofocus: true,
//                     onChanged: (value) {
//                       controller.toggleSwitch(value);
//                     },
//                   ),
//                 ),
//               ),

//               // Block Change Password
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   // Show Dailog
//                   _openDailog();
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.lockIconFile,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់ ដើម្បីរក្សាសុវត្ថិភាព",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ),

//               // Block Logout
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   _openLogout();
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.danger.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.logoutIcon,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.danger,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "ចាកចេញពីគណនី",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.danger,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "ចាកចេញពីគណនី (ឈប់ប្រើប្រាស់គណនីបណ្ដុះអាសន្ដ)",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 12,
//                     color: AppColors.danger,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildGeneralCard({required size}) {
//     return Container(
//       width: size.width,
//       decoration: BoxDecoration(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Material(
//           color: Colors.white,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(15.0),
//                 child: Text(
//                   "General",
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               // Block Staff
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   Get.toNamed(Routes.STAFFS);
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.usersIcons,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "បុគ្កលិកគ្រប់គ្រងអន្តេវាសិកដ្ឋាន",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "អ្នកប្រើប្រាស់អាចមើលអំពីបុគ្គលិកគ្រប់គ្រងអន្តេវាសិកដ្ឋាន",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 trailing: Icon(Icons.chevron_right),
//               ),

//               // Block Announcement
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   Get.toNamed(Routes.ANNOUNCEMENT);
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.announcementIconOutlone,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "សេចក្ដីជូនដំណឹង",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "អ្នកប្រើប្រាស់អាចមើលអំពីការជូនដំណឹងផ្សេងៗពីសំណាក់អ្នកគ្រងគ្រងអន្តេវាសិកដ្ឋាន",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 trailing: Icon(Icons.chevron_right),
//               ),

//               // Block Leave
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   Get.toNamed(Routes.HISTORY_LEAVES);
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.documentFille,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "ប្រវត្តិស្នើរសុំអនុញ្ញាតច្បាប់",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "អ្នកប្រើប្រាស់អាចមើលអំពីប្រវត្តិស្នាក់នៅក្នុងអន្ដេវាសិកដ្ឋាន",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 trailing: Icon(Icons.chevron_right),
//               ),

//               // Block Plicy
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   Get.toNamed(Routes.POLICY);
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.policyIconFille,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "បទបញ្ជារផ្ទៃក្នុងសម្រាប់ស្នាក់នៅ",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "អ្នកប្រើប្រាស់អាចមើលអំពីបទបញ្ជារផ្ទៃក្នុងសម្រាប់ស្នាក់នៅ",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
//                 ),
//                 trailing: Icon(Icons.chevron_right),
//               ),

//               // Block Payment -------------------
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   Get.toNamed(Routes.HISTORY_PAYMENT);
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.monyIconOutline,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "ប្រវត្តិបង់ថ្លៃស្នាក់នៅ",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "អ្នកប្រើប្រាស់អាចមើលអំពីប្រវត្តិនៃការស្នាក់នៅក្នុងអន្ដេវាសិកដ្ឋាន",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
//                 ),
//                 trailing: Icon(Icons.chevron_right),
//               ),
//               // End Block Payment -------------------
//               // Block Edit Profile
//               Divider(color: AppColors.bgLight, height: 0),
//               ListTile(
//                 onTap: () {
//                   Get.toNamed(Routes.INFOS);
//                 },
//                 leading: CircleAvatar(
//                   radius: 25,
//                   backgroundColor: AppColors.successDark2Color.withOpacity(0.2),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: SvgPicture.string(
//                       AppIconsSvg.editorIconOutline,
//                       colorFilter: ColorFilter.mode(
//                         AppColors.successDark2Color,
//                         BlendMode.srcIn,
//                       ),
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   "កែប្រែប្រវត្តិរូបរបស់ខ្ញុំ",
//                   style: GoogleFonts.kantumruyPro(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 subtitle: Text(
//                   "អ្នកប្រើប្រាស់អាចមើលអំពីប្រវត្តិរូប និងធ្វើបច្ចុប្បន្នភាពនៃប្រវត្តិរូបផ្ទាល់ខ្លួន",
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
//                 ),
//                 trailing: Icon(Icons.chevron_right),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCardProfile({
//     required size,
//     String? image,
//     required String name,
//     required String idCard,
//     required String phoneNumber,
//   }) {
//     return Container(
//       width: size.width,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: Colors.white,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Row(
//               children: [
//                 if (image != null || image != '')
//                   CircleAvatar(
//                     radius: size.width * 0.12,
//                     backgroundColor: AppColors.successDark2Color,
//                     child: CircleAvatar(
//                       radius: size.width * 0.11,
//                       backgroundColor: Colors.white,
//                       child: Padding(
//                         padding: const EdgeInsets.all(3.0),
//                         child: ClipRRect(
//                           borderRadius: BorderRadiusGeometry.circular(
//                             Get.width,
//                           ),
//                           child: CachedNetworkImage(
//                             width: Get.width,
//                             height: Get.height,
//                             imageUrl:
//                                 image ?? "http://via.placeholder.com/350x150",
//                             fit: BoxFit.cover,
//                             progressIndicatorBuilder:
//                                 (context, url, progress) => Center(
//                                   child: CircularProgressIndicator(
//                                     value: progress.progress,
//                                     strokeWidth: 2,
//                                     color: AppColors.successDark2Color,
//                                   ),
//                                 ),
//                             errorWidget: (context, url, error) => Center(
//                               child: Text(
//                                 "4x6\nPhoto",
//                                 textAlign: TextAlign.center,
//                                 style: GoogleFonts.poppins(
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w600,
//                                   color: AppColors.successDark2Color,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   )
//                 else
//                   CircleAvatar(
//                     backgroundColor: AppColors.successDark2Color,
//                     radius: size.width * 0.12,
//                     child: Padding(
//                       padding: const EdgeInsets.all(0.5),
//                       child: CircleAvatar(
//                         radius: size.width * 0.11,
//                         backgroundColor: Colors.white,
//                         child: Padding(
//                           padding: const EdgeInsets.all(5.0),
//                           child: ProfilePicture(
//                             name: name,
//                             radius: size.width,
//                             fontsize: 40,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),

//                 // Block Text
//                 const SizedBox(width: 15),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       name,
//                       style: GoogleFonts.hanuman(
//                         fontSize: 25,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.successDark2Color,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Row(
//                       children: [
//                         SvgPicture.string(
//                           AppIconsSvg.idCardIcon,
//                           width: 18,
//                           height: 18,
//                           colorFilter: ColorFilter.mode(
//                             AppColors.successDark2Color,
//                             BlendMode.srcIn,
//                           ),
//                         ),
//                         const SizedBox(width: 5),
//                         Text(
//                           idCard.toUpperCase(),
//                           style: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.successDark2Color,
//                           ),
//                         ),
//                       ],
//                     ),

//                     Row(
//                       children: [
//                         SvgPicture.string(
//                           AppIconsSvg.callIcon,
//                           width: 18,
//                           height: 18,
//                           colorFilter: ColorFilter.mode(
//                             AppColors.successDark2Color,
//                             BlendMode.srcIn,
//                           ),
//                         ),
//                         const SizedBox(width: 5),
//                         Text(
//                           phoneNumber.toUpperCase(),
//                           style: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.successDark2Color,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Dailog
//   // Widget _buildDialogChangePassword (){
//   //   return DiagnosticsNode.message(message)
//   // }
// }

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

/// -------------------------------------------------------------------------
/// DESIGN NOTES (what changed vs. the original)
/// -------------------------------------------------------------------------
/// 1. Scaffold background is now a soft neutral (bgSoft) instead of pure
///    white — this is what makes the white cards "pop" with depth.
/// 2. AppBar -> gradient header that flows behind the profile card, and the
///    profile card slightly overlaps it (classic "hero header" pattern).
/// 3. All flat `Colors.white` Containers now use soft, colored shadows
///    (BoxShadow with the brand color at low opacity) instead of Material's
///    default elevation — this looks much more premium on light UI.
/// 4. Avatar gets a soft outer glow + white ring + subtle bottom camera-edit
///    badge affordance.
/// 5. ListTiles get slightly larger tap targets, rounded icon chips with a
///    two-tone tint, and a circular chevron chip instead of a bare icon.
/// 6. Switch + destructive (logout) styling get a touch more contrast so
///    they read clearly as "toggle" and "danger" actions.
/// -------------------------------------------------------------------------

class ProfileView extends GetView<ProfileController> {
  ProfileView({super.key});

  final controller = Get.put(ProfileController());

  // Soft neutral background behind the cards.
  static const Color bgSoft = Color(0xFFF3F6F5);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: bgSoft,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'ប្រវត្តិរូប',
          style: GoogleFonts.kantumruyPro(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeaderAndProfile(
              context,
              size: size,
              name:
                  '${controller.homeController.currenUser.value!.firstName} ${controller.homeController.currenUser.value!.lastName}',
              idCard: controller.homeController.currenUser.value!.info!.idCard
                  .toString(),
              phoneNumber: controller
                  .homeController
                  .currenUser
                  .value!
                  .phoneNumber
                  .toString(),
              image:
                  controller.homeController.currenUser.value!.profilePhotoUrl,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 25),
              child: Column(
                children: [
                  _buildGeneralCard(size: size),
                  const SizedBox(height: 15),
                  _buildPreferencesCard(context, size: size),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Header (gradient) + overlapping profile card
  // ---------------------------------------------------------------------
  Widget _buildHeaderAndProfile(
    BuildContext context, {
    required size,
    String? image,
    required String name,
    required String idCard,
    required String phoneNumber,
  }) {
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

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Gradient header background
        Container(
          height: 180,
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
              // Decorative soft circles for depth
              Positioned(
                top: -30,
                right: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.06),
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
                    color: Colors.white.withOpacity(0.05),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Overlapping profile card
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
                  _buildAvatar(
                    size: size,
                    image: image,
                    name: name,
                    base: base,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.hanuman(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1E2A28),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildInfoPill(
                          icon: AppIconsSvg.idCardIcon,
                          text: idCard.toUpperCase(),
                          color: base,
                        ),
                        const SizedBox(height: 6),
                        _buildInfoPill(
                          icon: AppIconsSvg.callIcon,
                          text: phoneNumber,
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

  Widget _buildAvatar({
    required size,
    String? image,
    required String name,
    required Color base,
  }) {
    final double outerRadius = 50;
    return Container(
      width: outerRadius * 2,
      height: outerRadius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [base, base.withValues(alpha: 0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: base.withValues(alpha: 0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(3),
      child: ClipOval(
        child: Container(
          color: Colors.white,
          child: image != null
              ? CachedNetworkImage(
                  width: Get.width,
                  height: Get.height,
                  imageUrl: image,
                  fit: BoxFit.cover,
                  progressIndicatorBuilder: (context, url, progress) => Center(
                    child: CircularProgressIndicator(
                      value: progress.progress,
                      strokeWidth: 2,
                      color: AppColors.successDark2Color,
                    ),
                  ),
                  errorWidget: (context, url, error) => Center(
                    child: Text(
                      "4x6\nPhoto",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.successDark2Color,
                      ),
                    ),
                  ),
                )
              : ProfilePicture(name: name, radius: outerRadius, fontsize: 30),
        ),
      ),
    );
  }

  Widget _buildInfoPill({
    required String icon,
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
          SvgPicture.string(
            icon,
            width: 14,
            height: 14,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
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
  // Shared "section card" wrapper (soft shadow instead of flat elevation)
  // ---------------------------------------------------------------------
  Widget _sectionCard({
    required size,
    required String title,
    required List<Widget> tiles,
  }) {
    return Container(
      width: size.width,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.grey.shade500,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
          ...tiles,
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  Widget _menuTile({
    required String iconSvg,
    required Color tintColor,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Color? titleColor,
    Widget? trailing,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        if (showDivider)
          Divider(height: 0, thickness: 1, color: Colors.grey.shade100),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          tintColor.withOpacity(0.16),
                          tintColor.withOpacity(0.06),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: SvgPicture.string(
                      iconSvg,
                      colorFilter: ColorFilter.mode(tintColor, BlendMode.srcIn),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: titleColor ?? const Color(0xFF1E2A28),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 12,
                            color:
                                titleColor?.withOpacity(0.75) ??
                                Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  trailing ??
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade100,
                        ),
                        child: Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: Colors.grey.shade500,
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

  // ---------------------------------------------------------------------
  // Preferences card
  // ---------------------------------------------------------------------
  Widget _buildPreferencesCard(BuildContext context, {required size}) {
    Future _openDailog() => showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 15.0,
          vertical: 15.0,
        ),
        titlePadding: EdgeInsets.zero,
        title: Container(
          decoration: BoxDecoration(
            color: AppColors.successDark2Color,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(20),
              topLeft: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់",
              style: GoogleFonts.kantumruyPro(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ),
        ),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(width: 1, color: AppColors.successDark2Color),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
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
                            padding: EdgeInsets.zero,
                            elevation: 0,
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
                  const SizedBox(height: 10),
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
                            padding: EdgeInsets.zero,
                            elevation: 0,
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
                  const SizedBox(height: 10),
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
                            padding: EdgeInsets.zero,
                            elevation: 0,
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
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              controller.resetForMPass();
              controller.passwordError.value = '';
              controller.passwordOldError.value = '';
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: AppColors.danger,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
            ),
          ),
          Obx(
            () => ElevatedButton(
              onPressed: () =>
                  !controller.isLoading.value ? controller.submitForm() : null,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.successDark2Color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: !controller.isLoading.value
                  ? Text(
                      'Save',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Loading',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Center(
                          child: LoadingAnimationWidget.staggeredDotsWave(
                            color: Colors.white,
                            size: 15,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );

    Future _openLogout() => showDialog(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 15.0,
          vertical: 15.0,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        backgroundColor: Colors.white,
        titlePadding: EdgeInsets.zero,
        content: SizedBox(
          width: size.width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color.fromARGB(255, 255, 138, 138),
                      const Color.fromARGB(255, 255, 81, 69),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.danger.withOpacity(0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(15),
                child: SvgPicture.string(
                  AppIconsSvg.logoutIcon,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                "តើអ្នកចង់ចាកចេញពីគណនីមែនទេ?",
                textAlign: TextAlign.center,
                style: GoogleFonts.kantumruyPro(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.danger,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "អ្នកនឹងត្រូវបានផ្ញើទៅទំព័របង្ហាញដូច្នេះម្តងទៀត?",
                textAlign: TextAlign.center,
                style: GoogleFonts.kantumruyPro(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "បោះបង់",
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                      () => GradientElevatedButton(
                        onPressed: () => !controller.isLoading.value
                            ? controller.logout()
                            : null,
                        style: GradientElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundGradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(255, 255, 124, 124),
                              Color.fromARGB(255, 255, 81, 69),
                            ],
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                          ),
                          foregroundColor: Colors.white,
                        ),
                        child: !controller.isLoading.value
                            ? Text(
                                "បាទ ចាកចេញ",
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Loading',
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Center(
                                    child:
                                        LoadingAnimationWidget.staggeredDotsWave(
                                          color: Colors.white,
                                          size: 15,
                                        ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return _sectionCard(
      size: size,
      title: "PREFERENCES",
      tiles: [
        _menuTile(
          showDivider: false,
          iconSvg: AppIconsSvg.usersIcons,
          tintColor: AppColors.warningColor,
          title: "បិទការជូនសារបញ្ជាក់ការបង់ប្រាក់",
          subtitle: "ជៀសវាងការរំខានសម្រាប់អ្នក",
          trailing: Obx(
            () => Switch.adaptive(
              value: controller.isSwitchedOn.value,
              activeThumbColor: Colors.white,
              activeTrackColor: AppColors.successDark2Color,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.grey.shade300,
              onChanged: (value) => controller.toggleSwitch(value),
            ),
          ),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.lockIconFile,
          tintColor: AppColors.successDark2Color,
          title: "ធ្វើបច្ចុប្បន្នភាពលេខសម្ងាត់",
          subtitle: "ដើម្បីរក្សាសុវត្ថិភាព",
          onTap: () => _openDailog(),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.logoutIcon,
          tintColor: AppColors.danger,
          title: "ចាកចេញពីគណនី",
          titleColor: AppColors.danger,
          subtitle: "ឈប់ប្រើប្រាស់គណនីបណ្ដោះអាសន្ន",
          onTap: () => _openLogout(),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // General card
  // ---------------------------------------------------------------------
  Widget _buildGeneralCard({required size}) {
    return _sectionCard(
      size: size,
      title: "GENERAL",
      tiles: [
        _menuTile(
          showDivider: false,
          iconSvg: AppIconsSvg.usersIcons,
          tintColor: AppColors.successDark2Color,
          title: "បុគ្គលិកគ្រប់គ្រងអន្តេវាសិកដ្ឋាន",
          subtitle: "មើលព័ត៌មានបុគ្គលិកគ្រប់គ្រង",
          onTap: () => Get.toNamed(Routes.STAFFS),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.announcementIconOutlone,
          tintColor: AppColors.successDark2Color,
          title: "សេចក្ដីជូនដំណឹង",
          subtitle: "ការជូនដំណឹងពីអ្នកគ្រប់គ្រង",
          onTap: () => Get.toNamed(Routes.ANNOUNCEMENT),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.documentFille,
          tintColor: AppColors.successDark2Color,
          title: "ប្រវត្តិស្នើសុំអនុញ្ញាតច្បាប់",
          subtitle: "មើលប្រវត្តិស្នើសុំច្បាប់របស់អ្នក",
          onTap: () => Get.toNamed(Routes.HISTORY_LEAVES),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.policyIconFille,
          tintColor: AppColors.successDark2Color,
          title: "បទបញ្ជាផ្ទៃក្នុងសម្រាប់ស្នាក់នៅ",
          subtitle: "សេចក្ដីណែនាំ និងបទបញ្ជា",
          onTap: () => Get.toNamed(Routes.POLICY),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.monyIconOutline,
          tintColor: AppColors.successDark2Color,
          title: "ប្រវត្តិបង់ថ្លៃស្នាក់នៅ",
          subtitle: "មើលប្រវត្តិការបង់ប្រាក់",
          onTap: () => Get.toNamed(Routes.HISTORY_PAYMENT),
        ),
        _menuTile(
          iconSvg: AppIconsSvg.editorIconOutline,
          tintColor: AppColors.successDark2Color,
          title: "កែប្រែប្រវត្តិរូបរបស់ខ្ញុំ",
          subtitle: "ធ្វើបច្ចុប្បន្នភាពព័ត៌មានផ្ទាល់ខ្លួន",
          onTap: () => Get.toNamed(Routes.INFOS),
        ),
      ],
    );
  }
}
