// ignore_for_file: deprecated_member_use

import 'dart:math';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/announcement_detail_controller.dart';

class AnnouncementDetailView extends GetView<AnnouncementDetailController> {
  const AnnouncementDetailView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'សេចក្ដីជូនដំណឹងលម្អិត',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.normal,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          controller.getByID(id: Get.arguments['id']);
        },
        color: AppColors.successDark2Color,
        backgroundColor: Colors.white,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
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

              if (controller.data.value!.data == null ||
                  controller.data.value!.isNull &&
                      !controller.isLoading.value) {
                return NotData();
              }

              return Column(
                children: [
                  Container(
                    width: size.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Text(
                            controller.data.value!.data!.title.toString(),
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 20,
                              fontWeight: FontWeight.normal,
                              color: AppColors.successDark2Color,
                            ),
                          ),
                        ),
                        Divider(
                          color: Colors.grey.withValues(alpha: 0.2),
                          height: 0,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: Text(
                            controller.data.value!.data!.description.toString(),
                            textAlign: TextAlign.justify,
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 16,
                              color: AppColors.successDark2Color,
                            ),
                          ),
                        ),
                        Divider(
                          color: Colors.grey.withValues(alpha: 0.2),
                          height: 0,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 20,
                            left: 20,
                            bottom: 15,
                            top: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.string(
                                    AppIconsSvg.dateIcon,
                                    width: 20,
                                    height: 20,
                                    colorFilter: ColorFilter.mode(
                                      AppColors.successDark2Color,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  Text(
                                    controller
                                        .formatDate(
                                          controller
                                              .data
                                              .value!
                                              .data!
                                              .createdAt,
                                        )
                                        .toString(),
                                    textAlign: TextAlign.left,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: AppColors.successDark2Color,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    size.width,
                                  ),
                                  color: AppColors.successDark2Color.withValues(
                                    alpha: 0.3,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 5,
                                  ),
                                  child: Text(
                                    controller
                                            .data
                                            .value!
                                            .data!
                                            .files!
                                            .isNotEmpty
                                        ? "File at down".toUpperCase()
                                        : 'No File',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.successDark2Color,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),
                  Column(
                    children: List.generate(
                      controller.data.value!.data!.files!.length,
                      (index) {
                        final item = controller.data.value!.data!.files![index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: item.fileType == 'application/pdf'
                              ? GestureDetector(
                                  onTap: () {
                                    // -------------------------
                                    Get.toNamed(
                                      Routes.PDF_VIEWER,
                                      arguments: {'url': item.fileUrl},
                                    );
                                  },
                                  child: Container(
                                    width: size.width,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(15.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: AppColors
                                                      .successDark2Color,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                    15.0,
                                                  ),
                                                  child: SvgPicture.string(
                                                    width: 24,
                                                    height: 24,
                                                    AppIconsSvg.documentOutline,
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          Colors.white,
                                                          BlendMode.srcIn,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    item.fileType.toString(),
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Text(
                                                    controller.formatFileSize(
                                                      item.fileSize!.toInt(),
                                                    ),
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 16,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Transform.rotate(
                                            angle: 180 * pi / 180,
                                            child: const Icon(
                                              Icons.arrow_back_ios,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    20,
                                  ),
                                  child: SizedBox(
                                    width: size.width,
                                    child: Padding(
                                      padding: const EdgeInsets.all(0),
                                      child: CachedNetworkImage(
                                        imageUrl: item.fileUrl.toString(),
                                        placeholder: (context, url) => Center(
                                          child: LoadingAnimationWidget.inkDrop(
                                            color: AppColors.successDark2Color,
                                            size: 25,
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                ),
                        );
                      },
                    ),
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
