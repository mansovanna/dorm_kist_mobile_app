import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/pick_date_field%20.dart';
import 'package:app_school_dorm/app/utils/pick_select_option_text_field.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';
import 'package:app_school_dorm/app/utils/text_area_field.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/infos_controller.dart';

class InfosView extends GetView<InfosController> {
  InfosView({super.key});

  @override
  final controller = Get.put(InfosController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ប្រវត្តិរូបរបស់ខ្ញុំ',
          style: GoogleFonts.kantumruyPro(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              // ------------------------------------
              Container(
                width: size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.amber,
                        radius: 60,
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ElevatedButton(
                            onPressed: () {
                              //
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.all(0),
                              backgroundColor: Colors.grey.shade200,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(
                                  size.width,
                                ),
                              ),
                            ),
                            child: CachedNetworkImage(
                              width: 150,
                              height: 150,
                              imageUrl: "http://via.placeholder.com/350x150",
                              fit: BoxFit.cover,
                              progressIndicatorBuilder:
                                  (context, url, progress) {
                                    return Center(
                                      child: CircularProgressIndicator(
                                        value: progress.progress,
                                      ),
                                    );
                                  },
                              errorWidget: (context, url, error) {
                                return Center(
                                  child: Text(
                                    "4x6 \n Photo",
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "អា ម៉ី",
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "kist-001".toUpperCase(),
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                          Text(
                            "096 900 9524".toUpperCase(),
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ---------------------------
              const SizedBox(height: 20),
              Container(
                width: size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      PickTextField(
                        isRequired: true,
                        controller: controller.idCardController,
                        label: 'លេខសម្គាល់និស្សិត',
                      ),
                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.firstNameController,
                        label: 'នាមត្រកូល',
                      ),

                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.lastNameController,
                        label: 'នាមខ្លួន',
                      ),
                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.userNameController,
                        label: 'អក្សរឡាតាំង',
                        hintText: 'ឈ្មោះជាអក្សរឡាតាំង',
                      ),
                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.emailController,
                        label: 'អ៊ីមែល',
                      ),
                      const SizedBox(height: 8),
                      PickDateField(
                        controller: controller.dateOfBirthController,
                        label: 'ថ្ងៃខែឆ្នាំកំណើត',
                        errorText: '',
                      ),
                      const SizedBox(height: 8),
                      PickSelectOptionTextField(
                        controller: controller.genderController,
                        label: "ភេទ",

                        items: ['male', 'female'],
                      ),
                      const SizedBox(height: 8),
                      TextAreaField(
                        controller: controller.addressController,
                        label: 'អាសយដ្ឋាន',
                        errorText: '',
                      ),
                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.phoneNumberController,
                        label: 'លេខទូរស័ព្ទ',
                      ),
                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.phoneNumberController,
                        label: 'លេខទូរស័ព្ទអាណាព្យបាល',
                      ),

                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.majorController,
                        label: 'ជំនាញ',
                      ),
                      const SizedBox(height: 8),
                      PickTextField(
                        isRequired: true,
                        controller: controller.yearController,
                        label: 'ឆ្នាំសិក្សា',
                      ),
                      const SizedBox(height: 8),
                      TextAreaField(
                        controller: controller.bioController,
                        label: 'ការពណ៌នា',
                        isRequired: true,
                        errorText: '',
                      ),
                      const SizedBox(height: 25),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.successDark2Color,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child: Text(
                                  'រក្សាទុក',
                                  style: GoogleFonts.kantumruyPro(
                                    fontSize: 16,
                                    color: Colors.white,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
