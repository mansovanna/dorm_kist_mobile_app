// ignore_for_file: unnecessary_null_comparison, annotate_overrides

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/history_leaves_controller.dart';

class HistoryLeavesView extends GetView<HistoryLeavesController> {
  HistoryLeavesView({super.key});
  final controller = Get.put(HistoryLeavesController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ប្រវត្តិស្នើរសុំច្បាប់',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.pageStatus.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return Obx(
                    () => ElevatedButton(
                      onPressed: () {
                        controller.setModeSelect(index);
                        controller.isSatatus.value = controller
                            .pageStatus[index]['value']
                            .toString();
                        controller.getAllData(
                          status: controller.pageStatus[index]['value']
                              .toString(),
                          perPage: controller.perPage.value,
                          page: controller.page.value,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: controller.isSelectIndex.value == index
                            ? AppColors.successDark2Color
                            : Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(size.width),
                        ),
                        side: BorderSide(
                          color: controller.isSelectIndex.value != index
                              ? AppColors.successDark2Color
                              : Colors.white,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 0,
                        ),
                      ),
                      child: Text(
                        controller.pageStatus[index]['name'].toString(),
                        style: GoogleFonts.kantumruyPro(
                          color: controller.isSelectIndex.value == index
                              ? Colors.white
                              : AppColors.successDark2Color,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => controller.getAllData(
                status: controller.isSatatus.value,
                perPage: controller.perPage.value,
                page: controller.page.value,
              ),

              backgroundColor: Colors.white,
              color: AppColors.successDark2Color,
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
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
                          padding: const EdgeInsets.only(
                            bottom: 15,
                            right: 15,
                            left: 15,
                          ),
                          child: Container(
                            width: size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text.rich(
                                        TextSpan(
                                          text: 'ID: ',
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: item.user!.info!.idCard!
                                                  .toUpperCase(),
                                              style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // ---------------------------
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            size.width,
                                          ),
                                          gradient: RadialGradient(
                                            center: Alignment.center,
                                            radius: 0.5,
                                            colors: [
                                              item.status == 'pending'
                                                  ? AppColors.warningColor
                                                        .withValues(alpha: 0.4)
                                                  : item.status == 'approved'
                                                  ? AppColors.successDark2Color
                                                        .withValues(alpha: 0.4)
                                                  : AppColors.danger.withValues(
                                                      alpha: 0.4,
                                                    ),
                                              item.status == 'pending'
                                                  ? AppColors.warningColor
                                                  : item.status == 'approved'
                                                  ? AppColors.successDark2Color
                                                  : AppColors.danger,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  // ------------------------------
                                  Text.rich(
                                    TextSpan(
                                      text: 'ឈ្មោះ៖ ',
                                      style: GoogleFonts.kantumruyPro(
                                        fontSize: 16,
                                      ),
                                      children: [
                                        TextSpan(
                                          text:
                                              '${item.user!.firstName ?? 'N/A'} ${item.user!.lastName ?? 'N/A'}',
                                          style: GoogleFonts.kantumruyPro(
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // ----------------------------------

                                  // ------------------------------
                                  Text.rich(
                                    TextSpan(
                                      text: 'ចំនួនថ្ងៃខែឈប់សម្រាក់៖ ',
                                      style: GoogleFonts.kantumruyPro(
                                        fontSize: 16,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: item.totalDays.toString(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // ----------------------------------

                                  // ------------------------------
                                  Text.rich(
                                    TextSpan(
                                      text: 'ថ្ងៃខែឈប់សម្រាក់៖ ',
                                      style: GoogleFonts.kantumruyPro(
                                        fontSize: 16,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: item.startDate,
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' | '.toUpperCase(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                          ),
                                        ),
                                        TextSpan(
                                          text: item.startDate,
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // ----------------------------------
                                  Text.rich(
                                    TextSpan(
                                      text: 'មូលហេតុ៖ ',
                                      style: GoogleFonts.kantumruyPro(
                                        fontSize: 16,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: item.reason,
                                          style: GoogleFonts.kantumruyPro(
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // ------

                                  // ------------------------------
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text.rich(
                                        TextSpan(
                                          text: 'បានពិនិត្យដោយ៖ ',
                                          style: GoogleFonts.kantumruyPro(
                                            fontSize: 16,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: item.approvedBy ?? 'N/A',
                                              style: GoogleFonts.kantumruyPro(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // ------
                                      Text(
                                        controller
                                            .formatDate(item.createdAt)
                                            .toString(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // ----------------------------------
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
        ],
      ),
    );
  }
}
