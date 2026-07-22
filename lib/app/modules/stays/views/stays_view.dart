// ignore_for_file: unrelated_type_equality_checks, unnecessary_brace_in_string_interps

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:material_table_view/material_table_view.dart';

import '../controllers/stays_controller.dart';

class StaysView extends GetView<StaysController> {
  StaysView({super.key});

  @override
  final controller = Get.put(StaysController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ប្រវត្តិការស្នាក់នៅ',
          style: GoogleFonts.kantumruyPro(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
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
                  controller.data.value!.data!.data!.isEmpty &&
                      !controller.isLoading.value) {
                return Center(child: NotData());
              }

              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: RefreshIndicator(
                  backgroundColor: Colors.white,
                  color: AppColors.successDark2Color,
                  onRefresh: () async => Future.wait([controller.getData()]),
                  child: TableView.builder(
                    physics: AlwaysScrollableScrollPhysics(),
                    columns: const [
                      TableColumn(width: 50),
                      TableColumn(width: 150),
                      TableColumn(width: 200),
                      TableColumn(width: 120),
                      TableColumn(width: 120),
                      TableColumn(width: 100),
                    ],
                    rowCount: controller.data.value!.data!.data!.length + 1,
                    rowHeight: 56,
                    rowBuilder: (context, row, contentBuilder) {
                      return Material(
                        type: MaterialType.transparency,
                        textStyle: GoogleFonts.kantumruyPro(
                          fontSize: 16,
                          color: AppColors.successDark2Color,
                        ),
                        child: contentBuilder(context, (context, column) {
                          // Header
                          if (row == 0) {
                            final headers = [
                              "No",
                              "Name",
                              "Build/Gender/Room",
                              "Start Date",
                              "End Date",
                              "Status",
                            ];

                            return Container(
                              alignment: Alignment.center,
                              color: AppColors.successDark2Color,
                              child: Text(
                                headers[column],
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }

                          final stay =
                              controller.data.value!.data!.data![row - 1];

                          switch (column) {
                            case 0:
                              return Center(child: Text("${row}"));

                            case 1:
                              return Center(
                                child: Text(
                                  '${stay.user?.firstName ?? ""} ${stay.user?.lastName ?? ""}',
                                ),
                              );

                            case 2:
                              return Center(
                                child: Text(
                                  "${stay.room?.building?.name ?? ''}/${controller.toTitleCase(stay.room?.building?.gender ?? '')}/${stay.room?.roomNumber ?? ''}",
                                ),
                              );

                            case 3:
                              return Center(
                                child: Text(
                                  controller.formatDate(stay.startDate) ?? "",
                                ),
                              );
                            case 4:
                              return Center(
                                child: Text(
                                  controller.formatDate(stay.endDate) ?? "N/A",
                                ),
                              );

                            case 5:
                              return Center(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: stay.status == 'active'
                                        ? Colors.green.withValues(alpha: 0.2)
                                        : Colors.deepOrange.withValues(
                                            alpha: 0.2,
                                          ),
                                    border: Border.all(
                                      width: 1,
                                      color: stay.status == 'active'
                                          ? Colors.green
                                          : Colors.deepOrange,
                                    ),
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
                                      controller.toTitleCase(stay.status ?? ""),
                                      style: GoogleFonts.poppins(fontSize: 12),
                                    ),
                                  ),
                                ),
                              );

                            default:
                              return const SizedBox();
                          }
                        }),
                      );
                    },
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
