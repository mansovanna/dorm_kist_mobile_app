// ignore_for_file: unnecessary_string_interpolations, unrelated_type_equality_checks

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/constant/app_images.dart';
import 'package:app_school_dorm/app/utils/pick_image_file.dart';
import 'package:app_school_dorm/app/utils/pick_select_option_text_field.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../controllers/payment_controller.dart';

class PaymentView extends GetView<PaymentController> {
  PaymentView({super.key});
  @override
  final controller = Get.put(PaymentController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'ការបង់ប្រាក់',
            style: GoogleFonts.kantumruyPro(fontSize: 18),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Obx(
              () => Column(
                children: [
                  Container(
                    width: size.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'បង់ថ្លៃស្នាក់នៅ',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: AppColors.successDark2Color,
                            ),
                          ),
                          Text(
                            'រាល់ការបង់ប្រាក់សូមពិនិត្យ និងបំពេញព័ត៌មានឲ្យបានត្រឹមត្រូវ',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey,
                            ),
                          ),
                          // const SizedBox(height: 10),
                          Divider(color: AppColors.greenDark),
                          SizedBox(
                            width: size.width,
                            height: 50,
                            child: GridView.builder(
                              scrollDirection: Axis.vertical,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisExtent: 50,
                                    crossAxisSpacing: 15,
                                    mainAxisSpacing: 15,
                                  ),
                              itemCount: controller.pages.length,
                              itemBuilder: (context, index) {
                                return Obx(
                                  () => ElevatedButton(
                                    onPressed: () {
                                      controller.setPayMode(index);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor:
                                          controller.isSelectIndexPage.value ==
                                              index
                                          ? AppColors.successDark2Color
                                          : AppColors.bgLight,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(10),
                                      ),
                                    ),
                                    child: Text(
                                      controller.pages[index],
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color:
                                            controller
                                                    .isSelectIndexPage
                                                    .value ==
                                                index
                                            ? Colors.white
                                            : AppColors.successDark2Color,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Block Page
                  IndexedStack(
                    index: controller.isSelectIndexPage.value,
                    children: [
                      _buildManualPayment(context),
                      _buildPayWayPayment(context),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildManualPayment(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: size.width,
              height: 55,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(controller.banks.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.all(5),
                    child: ElevatedButton(
                      onPressed: () {
                        controller.setIndexBanks(index);
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor:
                            controller.isSeletIndexBank.value == index
                            ? AppColors.successDark2Color
                            : AppColors.bgLight,
                        padding: EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: 30,
                        ),
                      ),
                      child: Text(
                        controller.banks[index].bankName,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: controller.isSeletIndexBank.value == index
                              ? Colors.white
                              : AppColors.successDark2Color,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // Block show QR
            const SizedBox(height: 10),

            Obx(() {
              if (controller.banks.isEmpty) {
                return SizedBox(
                  height: 200,
                  child: Center(
                    child: LoadingAnimationWidget.inkDrop(
                      color: AppColors.successDark2Color,
                      size: 30,
                    ),
                  ),
                );
              }

              final bank = controller.banks[controller.isSeletIndexBank.value];

              return Stack(
                children: [
                  SizedBox(
                    width: size.width,

                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: bank.qrImageUrl,

                        placeholder: (context, url) => SizedBox(
                          width: size.width,
                          height: 200,
                          child: Center(
                            child: LoadingAnimationWidget.inkDrop(
                              color: AppColors.successDark2Color,
                              size: 30,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          width: size.width,
                          height: 200,
                          decoration: BoxDecoration(
                            color: AppColors.bgLight,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(Icons.error, color: Colors.red),
                        ),
                      ),
                    ),
                  ),

                  // -------------
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: SizedBox(
                      width: 50,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: controller.isDownloading.value
                            ? null
                            : () {
                                if (controller
                                    .banks[controller.isSeletIndexBank.value]
                                    .qrImageUrl
                                    .isNotEmpty) {
                                  controller.downloadQRBank(
                                    controller
                                        .banks[controller
                                            .isSeletIndexBank
                                            .value]
                                        .qrImageUrl,
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppColors.successDark2Color,
                          padding: EdgeInsets.all(0),
                        ),

                        child: Obx(
                          () => IndexedStack(
                            index: controller.isDownloading.value ? 0 : 1,
                            children: [
                              // [0] = Progress
                              Center(
                                child: LoadingAnimationWidget.inkDrop(
                                  color: AppColors.danger,
                                  size: 25,
                                ),
                              ),
                              // [1] = Icon
                              Center(
                                child: Icon(
                                  Icons.download,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 10),
            // Block Account name
            // Obx(
            //   () => ,
            // ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: 'Bank Name: ',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                    children: [
                      TextSpan(
                        text: controller
                            .banks[controller.isSeletIndexBank.value]
                            .bankName,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ],
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: 'Owner Name: ',
                    style: GoogleFonts.poppins(fontSize: 16),
                    children: [
                      TextSpan(
                        text: controller
                            .banks[controller.isSeletIndexBank.value]
                            .ownerName,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ],
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: 'Account KHR: ',
                    style: GoogleFonts.poppins(fontSize: 16),
                    children: [
                      TextSpan(
                        text: controller
                            .banks[controller.isSeletIndexBank.value]
                            .accountKhr,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ],
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: 'Account USD: ',
                    style: GoogleFonts.poppins(fontSize: 16),
                    children: [
                      TextSpan(
                        text: controller
                            .banks[controller.isSeletIndexBank.value]
                            .accountUsd,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // const SizedBox(height: ,)
            Divider(color: AppColors.successDark2Color),
            Form(
              key: controller.formKey1,
              child: Column(
                children: [
                  // ------------------------------------------ Amount --------------------
                  PickTextField(
                    controller: controller.amountController,
                    label: "ចំនួនទឹកប្រាក់",
                    hintText: '0.00',
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.string(
                        AppIconsSvg.monyIconOutline,
                        width: 30,
                        height: 30,
                        colorFilter: ColorFilter.mode(
                          AppColors.successDark2Color,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    errorText: controller.amountError.value,
                    keyboardType: TextInputType.number,
                    onChanged: (value) => controller.validateAmount(value),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select ammount";
                      }
                      return null;
                    },
                  ),

                  // ----------------------------------------- End Amount ---------------------------
                  const SizedBox(height: 10),
                  // ----------------------------------------- Currency ----------------
                  PickSelectOptionTextField(
                    controller: controller.currencyController,
                    label: "ប្រភេទទឹកប្រាក់",
                    errorText: controller.currencyError.value,
                    items: ['khr', 'usd'],
                  ),
                  // ----------------------------------------- End Currency ----------------
                  const SizedBox(height: 10),
                  // ----------------------------------------- File ----------------
                  PickImageFile(
                    controller: controller.fileController,
                    label: 'វិក័យបត្រ',
                    hintText: "សូមជ្រើរើសវិក័យបត្រ",
                    errorText: controller.fileError.value,
                    onChanged: (value) =>
                        controller.validateFile(value.toString()),
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty &&
                              controller.fileError.value.isNotEmpty) {
                        return "Please select ammount";
                      }
                      return null;
                    },
                  ),
                  // ----------------------------------------- End File ----------------
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => ElevatedButton(
                            onPressed: controller.isLoading.value
                                ? null
                                : () {
                                    controller.submitPayManual();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: AppColors.successDark2Color,
                              padding: const EdgeInsets.all(14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                            ),
                            child: controller.isLoading.value
                                ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                AppColors.successDark2Color,
                                              ),
                                          backgroundColor:
                                              AppColors.successDarkColor,
                                          strokeWidth: 3,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        "Loding...",
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.successDark2Color,
                                        ),
                                      ),
                                    ],
                                  )
                                : Text(
                                    "បង់ប្រាក់ឥឡុវនេះ!",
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
    );
  }

  Widget _buildPayWayPayment(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          width: size.width,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // const SizedBox(height: ,)
                Divider(color: AppColors.successDark2Color),
                Form(
                  key: controller.formKey2,
                  child: Column(
                    children: [
                      // ------------------------------------------ Amount --------------------
                      PickTextField(
                        controller: controller.amountController,
                        label: "ចំនួនទឹកប្រាក់",
                        hintText: '0.00',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.string(
                            AppIconsSvg.monyIconOutline,
                            width: 30,
                            height: 30,
                            colorFilter: ColorFilter.mode(
                              AppColors.successDark2Color,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        errorText: controller.amountError.value,
                        keyboardType: TextInputType.number,
                        onChanged: (value) => controller.validateAmount(value),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please select ammount";
                          }
                          return null;
                        },
                      ),

                      // ----------------------------------------- End Amount ---------------------------
                      const SizedBox(height: 10),
                      // ----------------------------------------- Currency ----------------
                      PickSelectOptionTextField(
                        controller: controller.currencyController,
                        label: "ប្រភេទទឹកប្រាក់",
                        errorText: controller.currencyError.value,
                        items: ['khr', 'usd'],
                      ),
                      // ----------------------------------------- End Currency ----------------
                      const SizedBox(height: 10),

                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Obx(
                              () => ElevatedButton(
                                onPressed: controller.isLoading.value
                                    ? null
                                    : () {
                                        controller.submitPayWayl();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: AppColors.successDark2Color,
                                  padding: const EdgeInsets.all(14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      10,
                                    ),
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
                                                  AlwaysStoppedAnimation<Color>(
                                                    AppColors.successDark2Color,
                                                  ),
                                              backgroundColor:
                                                  AppColors.successDarkColor,
                                              strokeWidth: 3,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            "Loding...",
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color:
                                                  AppColors.successDark2Color,
                                            ),
                                          ),
                                        ],
                                      )
                                    : Text(
                                        "បង់ប្រាក់ឥឡុវនេះ!",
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
        // -----------------------
        const SizedBox(height: 15),
        // -----------------------
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: Stack(
            children: [
              Container(
                width: size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 75, bottom: 7),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 35),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${controller.payway.value.bakongName}'
                                  .toUpperCase(),
                              style: GoogleFonts.poppins(fontSize: 20),
                            ),
                            Row(
                              children: [
                                Text(
                                  '${controller.payway.value.amount}'
                                      .toUpperCase(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 35,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${controller.payway.value.isCurrency}'
                                      .toUpperCase(),
                                  style: GoogleFonts.poppins(fontSize: 20),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 25,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppColors.successDark2Color.withOpacity(
                                0.2,
                              ),
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: QrImageView(
                                data: controller.payway.value.qrString,
                                version: QrVersions.auto,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: size.width,
                decoration: BoxDecoration(color: AppColors.danger),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Image.asset(AppImages.khqr, height: 20),
                ),
              ),

              Positioned(
                right: -50,
                top: 10,
                child: Transform.rotate(
                  angle: 0.9,
                  child: Container(
                    width: 150,
                    height: 50,
                    color: AppColors.danger,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),
        Container(
          width: size.width,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    text: 'Expirece at:',
                    style: GoogleFonts.poppins(fontSize: 16),
                    children: [
                      TextSpan(
                        text: '120',
                        style: GoogleFonts.poppins(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: AppColors.danger,
                        ),
                      ),
                      TextSpan(
                        text: 's',
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.danger,
                    elevation: 0,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "បោះបង់",
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
