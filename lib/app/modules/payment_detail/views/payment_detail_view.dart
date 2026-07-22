import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/payment_detail_controller.dart';

class PaymentDetailView extends GetView<PaymentDetailController> {
  const PaymentDetailView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ព័ត៌មានលម្អិតនៃការបង់ប្រាក់',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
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

            if (controller.data.value!.data == null &&
                !controller.isLoading.value) {
              return Center(child: NotData());
            }
            return Column(
              children: [
                Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ឈ្មោះនិស្សិត៖',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Text(
                                  '${controller.data.value!.data!.user!.firstName ?? 'N/A'.toString()} ${controller.data.value!.data!.user!.lastName ?? 'N/A'.toString()}',
                                  style: GoogleFonts.kantumruyPro(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ចំនួនទឹកប្រាក់៖ ',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Text(
                                  '${controller.data.value!.data!.amount ?? 'N/A'} ${controller.data.value!.data!.isCurrency == 'usd' ? '\$' : '៛'}'
                                      .toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.danger,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'វិធីបង់៖ ',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color:
                                        controller.data.value!.data!.method ==
                                            'manual'
                                        ? AppColors.successDark2Color
                                              .withValues(alpha: 0.2)
                                        : Colors.blueAccent.withValues(
                                            alpha: 0.2,
                                          ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                      vertical: 5,
                                    ),
                                    child: Text(
                                      controller.toTitleCase(
                                        controller.data.value!.data!.method
                                            .toString(),
                                      ),
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color:
                                            controller
                                                    .data
                                                    .value!
                                                    .data!
                                                    .method ==
                                                'manual'
                                            ? AppColors.successDark2Color
                                            : Colors.blueAccent,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 5),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ថ្ងៃខែឆ្នាំបង់៖ ',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Text(
                                  controller
                                      .formatDate(
                                        controller.data.value!.data!.createdAt,
                                      )
                                      .toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 5),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ស្ថានភាព',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color:
                                        controller.data.value!.data!.status ==
                                            'approved'
                                        ? AppColors.green.withValues(alpha: 0.2)
                                        : controller.data.value!.data!.status ==
                                              'pending'
                                        ? AppColors.warningColor.withValues(
                                            alpha: 0.2,
                                          )
                                        : AppColors.danger.withValues(
                                            alpha: 0.2,
                                          ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                      vertical: 5,
                                    ),
                                    child: Text(
                                      controller.toTitleCase(
                                        controller.data.value!.data!.status
                                            .toString(),
                                      ),
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color:
                                            controller
                                                    .data
                                                    .value!
                                                    .data!
                                                    .status ==
                                                'approved'
                                            ? AppColors.green
                                            : controller
                                                      .data
                                                      .value!
                                                      .data!
                                                      .status ==
                                                  'pending'
                                            ? AppColors.warningColor
                                            : AppColors.danger,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ត្រួតពិនិត្យដោយ៖ ',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Text(
                                  controller.toTitleCase(
                                    controller.data.value!.data!.approvedBy
                                        .toString(),
                                  ),
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blueAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // ------------------------------
                        const SizedBox(height: 5),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ថ្ងៃខែឆ្នាំត្រួតពិនិត្យ៖ ',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                                Text(
                                  controller
                                      .formatDate(
                                        controller.data.value!.data!.approvedAt,
                                      )
                                      .toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blueAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // -------------------------------
                        const SizedBox(height: 15),
                        Container(
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: CachedNetworkImage(
                              imageUrl: controller.data.value!.data!.imageUrl
                                  .toString(),
                              progressIndicatorBuilder:
                                  (context, url, downloadProgress) => Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: LoadingAnimationWidget.hexagonDots(
                                      color: AppColors.successDark2Color,
                                      size: 30,
                                    ),
                                  ),
                              errorWidget: (context, url, error) => NotData(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
