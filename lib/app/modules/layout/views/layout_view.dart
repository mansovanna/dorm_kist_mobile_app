import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/modules/home/views/home_view.dart';
import 'package:app_school_dorm/app/modules/leave_request/views/leave_request_view.dart';
import 'package:app_school_dorm/app/modules/payment/views/payment_view.dart';
import 'package:app_school_dorm/app/modules/profile/views/profile_view.dart';
import 'package:app_school_dorm/app/modules/stays/views/stays_view.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/layout_controller.dart';

class LayoutView extends GetView<LayoutController> {
  const LayoutView({super.key});

  Widget _page(int index) {
    switch (index) {
      case 0:
        return HomeView();
      case 1:
        return LeaveRequestView();
      case 2:
        return PaymentView();
      case 3:
        return StaysView();
      case 4:
        return ProfileView();
      default:
        return HomeView();
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Obx(() => _page(controller.selectedIndex.value)),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.successDark2Color,
          selectedLabelStyle: GoogleFonts.kantumruyPro(
            fontSize: 12,
            fontWeight: FontWeight.normal,
          ),
          selectedFontSize: 12,
          selectedIconTheme: IconThemeData(color: AppColors.successDark2Color),

          items: List.generate(
            controller.titles.length,
            (index) => BottomNavigationBarItem(
              icon: controller.selectedIndex != index
                  ? controller.titles[index].icons.outline
                  : controller.titles[index].icons.filled,
              label: controller.titles[index].title,
            ),
          ),
          onTap: (value) => controller.selectedIndex.value = value,
        ),
      ),
    );
  }
}
