import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/annoutcement_controller.dart';

class AnnoutcementView extends GetView<AnnoutcementController> {
  const AnnoutcementView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'សេចក្ដីជូនដំណឹងផ្សេងៗ',
            style: GoogleFonts.kantumruyPro(
              fontWeight: FontWeight.normal,
              fontSize: 18,
            ),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async => controller.getDataAll(
          search: controller.searchController.text,
          per_page: controller.per_page.value,
          page: controller.page.value,
        ),
        color: AppColors.successDark2Color,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                // Block Search -----------------------------
                Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(size.width),
                  ),
                  child: TextField(
                    autocorrect: true,
                    onTapOutside: (pointerDownEvent) {
                      FocusScope.of(context).unfocus();
                    },
                    controller: controller.searchController,
                    onChanged: (value) =>
                        Future.delayed(Duration(seconds: 1), () {
                          controller.getDataAll(
                            search: controller.searchController.text,
                            per_page: controller.per_page.value,
                            page: controller.page.value,
                          );
                        }),
                    decoration: InputDecoration(
                      hintText: 'Search!',
                      hintStyle: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.withValues(alpha: 0.5),
                      ),
                      filled: true,
                      fillColor: Colors.grey.withValues(alpha: 0.1),
                      suffixIcon: ElevatedButton(
                        onPressed: () {
                          //
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: AppColors.successDark2Color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.only(
                              topRight: Radius.circular(size.width),
                              bottomRight: Radius.circular(size.width),
                            ),
                          ),
                        ),
                        child: SvgPicture.string(
                          AppIconsSvg.searchIcon,
                          width: 24,
                          height: 24,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(size.width),
                        borderSide: BorderSide(
                          width: 3,
                          color: AppColors.successDark2Color,
                        ),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.successDark2Color,
                        ),
                        borderRadius: BorderRadius.circular(size.width),
                      ),
                    ),
                  ),
                ),
                // End Block Search -------------------------
                const SizedBox(height: 15),
                // ------------------------------------------
                Obx(() {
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
                      controller.data.value!.data!.data!.isEmpty) {
                    return Center(child: NotData());
                  }

                  return Column(
                    children: List.generate(
                      controller.data.value!.data!.data!.length,
                      (index) {
                        final item = controller.data.value!.data!.data![index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: ElevatedButton(
                            onPressed: () {
                              Get.toNamed(
                                Routes.ANNOUNCEMENT_DETAIL,
                                arguments: {'id': item.id},
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 0.1,
                              backgroundColor: Colors.white,
                              padding: EdgeInsets.all(0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(20),
                              ),
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.title.toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.kantumruyPro(
                                            fontSize: 20,
                                            fontWeight: FontWeight.normal,
                                            color: AppColors.successDark2Color,
                                          ),
                                        ),
                                      ),

                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            size.width,
                                          ),
                                          color: item.files!.isNotEmpty
                                              ? Colors.green.withValues(
                                                  alpha: 0.3,
                                                )
                                              : Colors.redAccent.withValues(
                                                  alpha: 0.3,
                                                ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          child: Text(
                                            item.files!.isNotEmpty
                                                ? 'File'
                                                : "No file",
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              color: item.files!.isNotEmpty
                                                  ? Colors.green
                                                  : Colors.redAccent,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  // -------------------------------------
                                  const SizedBox(height: 10),

                                  Text(
                                    item.description.toString(),
                                    textAlign: TextAlign.left,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.kantumruyPro(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.blueGrey,
                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        controller
                                            .formatDate(item.createdAt)
                                            .toString(),
                                        style: GoogleFonts.poppins(
                                          color: Colors.blueGrey,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            "ឯកសារភ្ជាប់",
                                            style: GoogleFonts.kantumruyPro(
                                              color: Colors.blue,

                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            "ចុចមើល",
                                            style: GoogleFonts.kantumruyPro(
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
