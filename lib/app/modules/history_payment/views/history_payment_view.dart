// ignore_for_file: unrelated_type_equality_checks

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/history_payment_controller.dart';

class HistoryPaymentView extends GetView<HistoryPaymentController> {
  HistoryPaymentView({super.key});

  @override
  final controller = Get.put(HistoryPaymentController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ប្រវត្តិបង់ថ្លៃស្នាក់នៅ',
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
                separatorBuilder: (_, __) => const SizedBox(width: 15),
                itemBuilder: (context, index) {
                  return Obx(
                    () => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: ElevatedButton(
                        onPressed: () {
                          controller.setModeSelect(index);
                          controller.status.value = controller
                              .pageStatus[index]['value']
                              .toString();
                          controller.getHistory(
                            status: controller.status.value,
                            perPage: controller.perPage.value,
                            page: controller.page.value,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor:
                              controller.isSelectIndex.value == index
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
                            horizontal: 25,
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
                    ),
                  );
                },
              ),
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => Future.wait([
                controller.getHistory(
                  status: controller.status.value,
                  perPage: controller.perPage.value,
                  page: controller.page.value,
                ),
              ]),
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

                  if (controller.data.value?.data?.data == null ||
                      controller.data.value!.data!.data!.isEmpty) {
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
                          child: ElevatedButton(
                            onPressed: () {
                              Get.toNamed(
                                Routes.PAYMENT_DETAIL,
                                arguments: {'id': item.id},
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.all(20),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(20),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      '#${index + 1}',
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                        color: Colors.black,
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
                                                ? AppColors.successDarkColor
                                                      .withValues(alpha: 0.4)
                                                : AppColors.danger.withValues(
                                                    alpha: 0.4,
                                                  ),
                                            item.status == 'pending'
                                                ? AppColors.warningColor
                                                : item.status == 'approved'
                                                ? AppColors.successDarkColor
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
                                      color: Colors.black,
                                    ),
                                    children: [
                                      TextSpan(
                                        text:
                                            '${item.user!.firstName ?? 'N/A'} ${item.user!.lastName ?? 'N/A'}'
                                                .toUpperCase(),
                                        style: GoogleFonts.kantumruyPro(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // ----------------------------------
                                const SizedBox(height: 5),
                                // ------------------------------
                                Text.rich(
                                  TextSpan(
                                    text: 'ចំនួនទឹកប្រាក់៖ ',
                                    style: GoogleFonts.kantumruyPro(
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                    children: [
                                      TextSpan(
                                        text:
                                            item.amount ?? 'N/A'.toUpperCase(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          color: AppColors.danger,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      TextSpan(
                                        text: item.isCurrency == 'usd'
                                            ? '​ \$'
                                            : ' ៛'.toUpperCase(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          color: AppColors.danger,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // ----------------------------------
                                const SizedBox(height: 5),
                                // ------------------------------
                                Row(
                                  children: [
                                    Text(
                                      "វិធីបង់៖ ",
                                      style: GoogleFonts.kantumruyPro(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: item.method == 'manual'
                                            ? AppColors.successDark2Color
                                            : AppColors.primaryColor,
                                        borderRadius: BorderRadius.circular(
                                          size.width,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 15,
                                          vertical: 5,
                                        ),
                                        child: Text(
                                          controller.toTitleCase(
                                            item.method.toString(),
                                          ),
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                // ----------------------------------
                                const SizedBox(height: 5),
                                // ------

                                // ------------------------------
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // ------------------------------
                                    Row(
                                      children: [
                                        Text(
                                          "ត្រួតពិនិត្យដោយ៖ ",
                                          style: GoogleFonts.kantumruyPro(
                                            fontSize: 16,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          controller.toTitleCase(
                                            item.approvedBy.toString(),
                                          ),
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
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
