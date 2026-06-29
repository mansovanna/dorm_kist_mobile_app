// ignore_for_file: unnecessary_overrides
import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/data/models/bottom_navigation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class LayoutController extends GetxController {
  final RxList<BottomNavigationModel> titles = <BottomNavigationModel>[
    BottomNavigationModel(
      title: 'ដើមទំព័រ',
      icons: NavIconModel(
        outline: SvgPicture.string(
          AppIconsSvg.homeOutline,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
        filled: SvgPicture.string(
          AppIconsSvg.homeFille,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),

    BottomNavigationModel(
      title: 'សុំច្បាប់',
      icons: NavIconModel(
        outline: SvgPicture.string(
          AppIconsSvg.documentOutline,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
        filled: SvgPicture.string(
          AppIconsSvg.documentFille,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),

    BottomNavigationModel(
      title: 'បង់ថ្លៃស្នាក់នៅ',
      icons: NavIconModel(
        outline: SvgPicture.string(
          AppIconsSvg.paymentOutline,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
        filled: SvgPicture.string(
          AppIconsSvg.paymentFille,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),

    BottomNavigationModel(
      title: 'ប្រវត្តិស្នាក់នៅ',
      icons: NavIconModel(
        outline: SvgPicture.string(
          AppIconsSvg.bedOutline,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
        filled: SvgPicture.string(
          AppIconsSvg.bedFille,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),

    BottomNavigationModel(
      title: 'ប្រវត្តិរូប',
      icons: NavIconModel(
        outline: SvgPicture.string(
          AppIconsSvg.userIconFille,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
        filled: SvgPicture.string(
          AppIconsSvg.userFille,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.successDark2Color,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),
  ].obs;

  final selectedIndex = 0.obs;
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
