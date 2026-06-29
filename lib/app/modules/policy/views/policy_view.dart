import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/policy_controller.dart';

class PolicyView extends GetView<PolicyController> {
  const PolicyView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'បទបញ្ជារផ្ទៃក្នុង',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async => controller.getData(
          search: controller.search.value,
          perPage: controller.perPage.value,
          page: controller.page.value,
        ),
        backgroundColor: Colors.white,
        color: AppColors.successDark2Color,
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

              if (controller.data.value!.data!.data == null ||
                  controller.data.value!.data!.data!.isEmpty &&
                      !controller.isLoading.value) {
                return Center(child: NotData());
              }

              return Column(
                children: List.generate(
                  controller.data.value!.data!.data!.length,
                  (index) {
                    final item = controller.data.value!.data!.data![index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Container(
                        width: size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title.toString(),
                                textAlign: TextAlign.start,
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.string(
                                        AppIconsSvg.dateIcon,
                                        width: 20,
                                        height: 20,
                                        colorFilter: ColorFilter.mode(
                                          Colors.blueGrey,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                      Text(
                                        controller
                                            .formatDate(item.createdAt)
                                            .toString(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.blueGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      await Get.toNamed(
                                        Routes.PDF_VIEWER,
                                        arguments: {'url': item.fileUrl},
                                      );
                                    },
                                    child: Text(
                                      item.fileUrl!.isNotEmpty
                                          ? "View ${item.fileType}"
                                                .toUpperCase()
                                          : 'Not File'.toUpperCase(),
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.successDark2Color,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                color: AppColors.successDark2Color.withValues(
                                  alpha: 0.2,
                                ),
                              ),
                              Text(
                                item.description.toString(),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
