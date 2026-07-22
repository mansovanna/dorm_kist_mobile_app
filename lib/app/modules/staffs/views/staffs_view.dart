import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/card_info_staff.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/staffs_controller.dart';

class StaffsView extends GetView<StaffsController> {
  const StaffsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'បុគ្គលិកអន្តេវាសិកដ្ឋាន',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.normal,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async => await controller.getStaffs(),
        backgroundColor: Colors.white,
        color: AppColors.successDark2Color,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Obx(() {
              if (controller.isLoading.value) {
                return Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Center(
                    child: LoadingAnimationWidget.fourRotatingDots(
                      color: AppColors.successDark2Color,
                      size: 24,
                    ),
                  ),
                );
              }

              if (controller.data.value!.data!.data == null ||
                  controller.data.value!.data!.data!.isEmpty &&
                      !controller.isLoading.value) {
                return Center(child: NotData());
              }

              return Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      mainAxisSpacing: 15,
                      mainAxisExtent: Get.width * 0.61,
                    ),
                    itemCount: controller.data.value!.data!.data!.length,

                    itemBuilder: (context, index) {
                      final item = controller.data.value!.data!.data![index];
                      return CardInfoStaff(
                        name: item.userName.toString(),
                        bio: item.bio.toString(),
                        phoneNumber: item.phoneNumber.toString(),
                        email: item.email.toString(),
                        image: item.profilePhotoUrl.toString(),
                      );
                    },
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
