import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/pick_date_field%20.dart';
import 'package:app_school_dorm/app/utils/text_area_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/leave_request_controller.dart';

class LeaveRequestView extends GetView<LeaveRequestController> {
  const LeaveRequestView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LeaveRequestController());
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'ការស្នើសុំច្បាប់',
            style: GoogleFonts.kantumruyPro(fontSize: 18),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              width: size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'សំណើរស្នើសុំច្បាប់ឈប់',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 18,
                        color: AppColors.successDark2Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'សូមបំពេញរាល់ព័ត៌មាន និងមានឲ្យបានត្រឹមត្រូវមុនពេលចុចបញ្ជូន',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 15),
                    // ------------------
                    Form(
                      key: controller.formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => PickDateField(
                              controller: controller.startDateController,
                              errorText: controller.startDateError.value,
                              label: "ថ្ងៃចាប់ផ្ដើម",
                              onChanged: (value) =>
                                  controller.validateStartDate(value),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please select date";
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          Obx(
                            () => PickDateField(
                              controller: controller.endDateController,
                              label: "ថ្ងៃចាប់ផ្ដើម",
                              errorText: controller.endDateError.value,
                              onChanged: (value) =>
                                  controller.validateEndDate(value),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please select date";
                                }
                                return null;
                              },
                            ),
                          ),
                          // -------------
                          // End End Date Selection
                          const SizedBox(height: 10),

                          // Reason
                          Obx(
                            () => TextAreaField(
                              controller: controller.reasonController,
                              label: "មូលហេតុ",
                              errorText: controller.reasonError.value,
                              onChanged: (value) =>
                                  controller.validateReason(value),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please select date";
                                }
                                return null;
                              },
                            ),
                          ),

                          // End Block Reason -----------

                          // block Button submit --------------------
                          const SizedBox(height: 30),
                          Row(
                            children: [
                              Expanded(
                                child: Obx(
                                  () => ElevatedButton(
                                    onPressed: controller.isLoading.value
                                        ? null
                                        : () {
                                            controller.submitForm();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor:
                                          AppColors.successDark2Color,
                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(10),
                                      ),
                                    ),
                                    child: controller.isLoading.value
                                        ? Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const SizedBox(
                                                width: 18,
                                                height: 18,
                                                child: CircularProgressIndicator(
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                        Color
                                                      >(
                                                        AppColors
                                                            .successDark2Color,
                                                      ),
                                                  backgroundColor: AppColors
                                                      .successDarkColor,
                                                  strokeWidth: 3,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                "Loding...",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors
                                                      .successDark2Color,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Text(
                                            "ដាក់ស្នើរ",
                                            style: GoogleFonts.kantumruyPro(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
