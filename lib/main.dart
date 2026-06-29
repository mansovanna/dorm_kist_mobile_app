import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/services/storage_service.dart';
import 'package:app_school_dorm/app/data/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  await Get.putAsync(() => ApiService().init());
  final textTheme = GoogleFonts.kantumruyProTextTheme();
  final colorsBG = AppColors.successDark2Color;
  final textStyle = GoogleFonts.kantumruyPro(fontSize: 18, color: Colors.white);
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: textTheme,
        scaffoldBackgroundColor: AppColors.bgLight,
        appBarTheme: AppBarTheme(
          actionsIconTheme: IconThemeData(color: Colors.white),
          backgroundColor: colorsBG,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          titleTextStyle: textStyle,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
    ),
  );
}
