import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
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
            child: Obx(
              () => Padding(
                padding: const EdgeInsets.all(8.0),
                child: TableView.builder(
                  columns: const [
                    TableColumn(width: 60),
                    TableColumn(width: 150),
                    TableColumn(width: 120),
                    TableColumn(width: 120),
                    TableColumn(width: 100),
                  ],
                  rowCount: controller.stays.length + 1,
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
                            "ល.រ",
                            "ឈ្មោះ",
                            "បន្ទប់",
                            "ថ្ងៃចូល",
                            "ស្ថានភាព",
                          ];

                          return Container(
                            alignment: Alignment.center,
                            color: AppColors.successDark2Color,
                            child: Text(
                              headers[column],
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: Colors.white,
                              ),
                            ),
                          );
                        }

                        final stay = controller.stays[row - 1];

                        switch (column) {
                          case 0:
                            return Center(child: Text("${row}"));

                          case 1:
                            return Center(
                              child: Text(stay.user?.userName ?? ""),
                            );

                          case 2:
                            return Center(
                              child: Text(
                                "${stay.room?.building?.name ?? ''}-${stay.room?.roomNumber ?? ''}",
                              ),
                            );

                          case 3:
                            return Center(child: Text(stay.startDate ?? ""));

                          case 4:
                            return Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.2),
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.green,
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
                                    stay.status ?? "",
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
            ),
          ),
        ],
      ),
    );
  }
}
