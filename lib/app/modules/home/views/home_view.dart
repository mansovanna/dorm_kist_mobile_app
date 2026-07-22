// ignore_for_file: unnecessary_string_interpolations

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/constant/app_images.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/card_info_staff.dart';
import 'package:app_school_dorm/app/utils/card_info_user.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController>
{
  HomeView({super.key});

  @override
  final controller = Get.put(HomeController());

  // ---- Static / fixed size constants (no longer based on MediaQuery) ----
  static const double _appBarAvatarSize = 48; // matches CircleAvatar radius 24 * 2
  static const double _loadingCardHeight = 250;
  static const double _announcementCardWidth = double.infinity;
  static const double _statusBadgeRadius = 50;

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: AppColors.successDark2Color,
            toolbarHeight: 70.0,
            actionsPadding: const EdgeInsets.symmetric(horizontal: 15),
            leading: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Image.asset(AppImages.logo)
            ),
            centerTitle: true,
            title: Text('drom app'.toUpperCase(), style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 24)),
            actions: [
              const SizedBox(width: 15),
              CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 24,
                  child: Obx(()
                  {
                    final user = controller.currenUser.value;

                    if (user == null || user.profilePhotoUrl == null)
                    {
                      return const Icon(Icons.person);
                    }

                    return Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(width: 2, color: Colors.white)

                        ),
                        child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(_appBarAvatarSize),
                            child: CachedNetworkImage(
                                width: _appBarAvatarSize,
                                height: _appBarAvatarSize,
                                imageUrl: user.profilePhotoUrl!,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                                errorWidget: (context, url, error) =>
                                const Icon(Icons.error)
                            )
                        )
                    );
                  }
                  )
              )
            ]
        ),

        body: RefreshIndicator(
            onRefresh: () =>
                Future.wait([controller.getStaffs(), controller.getOnyAnnount()]),
            color: AppColors.successDark2Color,
            backgroundColor: Colors.white,
            child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                        children: [
                          // Block Card Info
                          Obx(()
                          {
                            if (controller.isLoading.value)
                            {
                              return LoadingAnimationWidget.twistingDots(
                                  leftDotColor: const Color(0xFF1A1A3F),
                                  rightDotColor: const Color(0xFFEA3799),
                                  size: 200
                              );
                            }

                            return CardInfoUser(
                                image: controller.currenUser.value!.profilePhotoUrl,
                                name:
                                '${controller.currenUser.value!.firstName} ${controller.currenUser.value!.lastName}',
                                idCard: controller.currenUser.value!.info!.idCard
                                    .toString(),
                                phoneNumber: controller.currenUser.value!.phoneNumber
                                    .toString(),
                                title: 'អន្តេរវាសិកដ្ឋាន សូមស្វាគមន៍'
                            );
                          }
                          ),
                          // End Block Card Info

                          // Block Staff Info
                          const SizedBox(height: 15),
                          Obx(()
                          {
                            if (controller.isLoadingStaff.value)
                            {
                              return Container(
                                  width: double.infinity,
                                  height: _loadingCardHeight,
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(20)
                                  ),
                                  child: Center(
                                      child: LoadingAnimationWidget.fourRotatingDots(
                                          color: AppColors.successDark2Color,
                                          size: 24
                                      )
                                  )
                              );
                            }
                            if (controller.announts.value?.data == null &&
                                !controller.isLoadingAnnoucement.value)
                            {
                              return const Text("Data is not found!");
                            }
                            return Column(
                                children: [
                                  ExpandablePageView(
                                      controller: controller.pageController,
                                      loop: true,
                                      children: List.generate(
                                          controller.staffs.value!.data!.data!.length,
                                              (index)
                                          {
                                            final item =
                                            controller.staffs.value!.data!.data![index];
                                            return AnimatedBuilder(
                                                animation: controller.pageController,
                                                builder: (context, child)
                                                {
                                                  double value = 1.0;
                                                  try
                                                  {
                                                    if (controller.pageController.hasClients &&
                                                        controller
                                                            .pageController
                                                            .position
                                                            .haveDimensions)
                                                    {
                                                      value =
                                                          controller.pageController.page! - index;
                                                      value = (1 - (value.abs() * 0.25)).clamp(
                                                          0.85,
                                                          1.0
                                                      );
                                                    }
                                                  }
                                                  catch (_)
                                                  {
                                                  }
                                                  return Transform.scale(
                                                      scale: value,
                                                      child: child
                                                  );
                                                },
                                                child: Center(
                                                    child: CardInfoStaff(
                                                        name:
                                                        [item.firstName, item.lastName]
                                                            .where(
                                                                (e) => e != null && e.isNotEmpty
                                                        )
                                                            .join(' ')
                                                            .isNotEmpty
                                                            ? [item.firstName, item.lastName]
                                                            .where(
                                                                (e) =>
                                                            e != null && e.isNotEmpty
                                                        )
                                                            .join(' ')
                                                            : (item.userName ?? ''),

                                                        bio: item.bio ?? '',
                                                        phoneNumber: item.phoneNumber ?? '',
                                                        email: item.email ?? '',
                                                        image: item.profilePhotoUrl ?? ''
                                                    )
                                                )
                                            );
                                          }
                                      )
                                  ),
                                  const SizedBox(height: 15),

                                  SmoothPageIndicator(
                                      controller: controller.pageController,
                                      count: controller.staffs.value!.data!.data!.length,

                                      effect: ScrollingDotsEffect(
                                          activeStrokeWidth: 2.6,
                                          activeDotScale: 1.3,
                                          maxVisibleDots: 5,
                                          radius: 8,
                                          spacing: 10,
                                          dotHeight: 12,
                                          dotWidth: 12,
                                          activeDotColor: AppColors.successDark2Color
                                      ),
                                      onDotClicked: (index) =>
                                          controller.pageController.animateToPage(
                                              index,
                                              duration: const Duration(milliseconds: 300),
                                              curve: Curves.easeInOut
                                          )
                                  )
                                ]
                            );
                          }
                          ),

                          // ------------------------
                          // Notification
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                    'ការជូនដំណឹង',
                                    style: GoogleFonts.kantumruyPro(
                                        fontSize: 18,
                                        color: AppColors.successDark2Color,
                                        fontWeight: FontWeight.w500
                                    )
                                ),
                                TextButton(
                                    onPressed: ()
                                    {
                                      Get.toNamed(Routes.ANNOUNCEMENT);
                                    },
                                    child: Text(
                                        'មើលបន្ថែម',
                                        style: GoogleFonts.kantumruyPro(
                                            fontSize: 16,
                                            color: AppColors.successDark2Color,
                                            fontWeight: FontWeight.w500
                                        )
                                    )
                                )
                              ]
                          ),

                          const SizedBox(height: 8),
                          Obx(()
                          {
                            if (controller.isLoadingAnnoucement.value)
                            {
                              return Container(
                                  width: double.infinity,
                                  height: _loadingCardHeight,
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(20)
                                  ),
                                  child: Center(
                                      child: LoadingAnimationWidget.fourRotatingDots(
                                          color: AppColors.successDark2Color,
                                          size: 24
                                      )
                                  )
                              );
                            }
                            else if (controller.announts.value!.data == null ||
                                controller.isLoadingAnnoucement.value)
                            {
                              return Container(
                                  width: double.infinity,
                                  height: _loadingCardHeight,
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(20)
                                  ),
                                  child: Center(child: Text("Is not data"))
                              );
                            }

                            return ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(20),
                                child: Container(
                                    width: _announcementCardWidth,
                                    decoration: BoxDecoration(color: AppColors.warningColor),
                                    child: Padding(
                                        padding: const EdgeInsets.only(left: 5),
                                        child: Container(
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(20)
                                            ),
                                            child: Padding(
                                                padding: const EdgeInsets.all(15),
                                                child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Container(
                                                                decoration: BoxDecoration(
                                                                    color: AppColors.warningColor
                                                                        .withValues(alpha: 0.3),
                                                                    borderRadius: BorderRadius.circular(
                                                                        _statusBadgeRadius
                                                                    ),
                                                                    border: Border.all(
                                                                        width: 1,
                                                                        color: AppColors.warningColor
                                                                    )
                                                                ),
                                                                child: Padding(
                                                                    padding: const EdgeInsets.symmetric(
                                                                        vertical: 5,
                                                                        horizontal: 10
                                                                    ),
                                                                    child: Text(
                                                                        '${controller.announts.value?.data?.status}',
                                                                        style: GoogleFonts.poppins(
                                                                            fontSize: 10,
                                                                            color: AppColors.warningColor,
                                                                            fontWeight: FontWeight.w500
                                                                        )
                                                                    )
                                                                )
                                                            ),

                                                            Row(
                                                                children: [
                                                                  SvgPicture.string(
                                                                      AppIconsSvg.dateIcon,
                                                                      width: 20,
                                                                      height: 20,
                                                                      colorFilter: ColorFilter.mode(
                                                                          AppColors.successDark2Color,
                                                                          BlendMode.srcIn
                                                                      )
                                                                  ),
                                                                  Text(
                                                                      controller.formatDate(
                                                                          controller
                                                                              .announts
                                                                              .value
                                                                              ?.data
                                                                              ?.createdAt
                                                                      ) ??
                                                                          'N/A',
                                                                      style: GoogleFonts.poppins(
                                                                          fontSize: 12,
                                                                          color: AppColors.successDark2Color,
                                                                          fontWeight: FontWeight.normal
                                                                      )
                                                                  )
                                                                ]
                                                            )
                                                          ]
                                                      ),
                                                      const SizedBox(height: 10),
                                                      Text(
                                                          '${controller.announts.value!.data!.title ?? 'N/A'}',
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: GoogleFonts.kantumruyPro(
                                                              fontSize: 20,
                                                              color: AppColors.successDark2Color,
                                                              fontWeight: FontWeight.normal
                                                          )
                                                      ),
                                                      const SizedBox(height: 8),

                                                      Text(
                                                          '${controller.announts.value!.data!.description ?? 'N/A'}',
                                                          maxLines: 5,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: GoogleFonts.kantumruyPro(
                                                              fontSize: 16,
                                                              color: AppColors.successDark2Color,
                                                              fontWeight: FontWeight.normal
                                                          )
                                                      ),

                                                      const SizedBox(height: 10),
                                                      Row(
                                                          children: [
                                                            InkWell(
                                                                onTap: ()
                                                                {
                                                                  Get.toNamed(
                                                                      Routes.ANNOUNCEMENT_DETAIL,
                                                                      arguments:
                                                                      {
                                                                        'id': controller
                                                                            .announts
                                                                            .value!
                                                                            .data!
                                                                            .id
                                                                      }
                                                                  );
                                                                },
                                                                child: Text(
                                                                    'មើលបន្ថែម →',
                                                                    style: GoogleFonts.kantumruyPro(
                                                                        fontSize: 14,
                                                                        color: AppColors.successDark2Color,
                                                                        fontWeight: FontWeight.w500
                                                                    )
                                                                )
                                                            )
                                                          ]
                                                      )
                                                    ]
                                                )
                                            )
                                        )
                                    )
                                )
                            );
                          }
                          ),
                        ]
                    )
                )
            )
        )
    );
  }
}