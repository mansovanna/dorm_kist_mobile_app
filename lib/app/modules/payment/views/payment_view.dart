// ignore_for_file: deprecated_member_use, invalid_null_aware_operator, unnecessary_string_interpolations, unrelated_type_equality_checks

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:app_school_dorm/app/constant/app_images.dart';
import 'package:app_school_dorm/app/utils/not_data.dart';
import 'package:app_school_dorm/app/utils/pick_image_file.dart';
import 'package:app_school_dorm/app/utils/pick_select_option_text_field.dart';
import 'package:app_school_dorm/app/utils/pick_text_field.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bakong_khqr/core/khqr_curency.dart';
import 'package:flutter_bakong_khqr/view/bakong_khqr.dart';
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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ការបង់ប្រាក់',
          style: GoogleFonts.kantumruyPro(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async => controller.getBanks(),
        backgroundColor: Colors.white,
        color: AppColors.successDark2Color,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Obx(
              () => Column(
                children: [
                  _buildPaymentModeToggle(size),
                  const SizedBox(height: 15),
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

  // ---------------------------------------------------------------------
  // Section: Payment mode toggle (Manual / PayWay)
  // ---------------------------------------------------------------------
  Widget _buildPaymentModeToggle(Size size) {
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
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
            Divider(color: AppColors.greenDark),
            SizedBox(
              width: size.width,
              height: 45,
              child: GridView.builder(
                scrollDirection: Axis.vertical,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 45,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemCount: controller.pages.length,
                itemBuilder: (context, index) => Obx(() {
                  final isSelected =
                      controller.isSelectIndexPage.value == index;
                  return ElevatedButton(
                    onPressed: () => controller.setPayMode(index),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: isSelected
                          ? AppColors.successDark2Color
                          : AppColors.bgLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      controller.pages[index],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? Colors.white
                            : AppColors.successDark2Color,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Section: Manual bank transfer payment
  // ---------------------------------------------------------------------
  Widget _buildManualPayment(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => _buildBankPickerAndDetails(size)),
            Divider(color: AppColors.successDark2Color),
            Form(
              key: controller.formKey1,
              child: Column(
                children: [
                  _buildAmountCurrencyFields(),
                  const SizedBox(height: 10),
                  PickImageFile(
                    controller: controller.fileController,
                    label: 'វិក័យបត្រ',
                    hintText: "សូមជ្រើសរើសវិក័យបត្រ",
                    errorText: controller.fileError.value,
                    onChanged: (value) =>
                        controller.validateFile(value.toString()),
                    validator: (value) {
                      if (value == null ||
                          (value.isEmpty &&
                              controller.fileError.value.isNotEmpty)) {
                        return "សូមជ្រើសរើសវិក័យបត្រ";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSubmitButton(controller.submitPayManual),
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

  /// Handles loading / empty states, bank selector chips, QR + download
  /// button, and the selected bank's account details.
  Widget _buildBankPickerAndDetails(Size size) {
    if (controller.isLoad.value) {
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

    final data = controller.banks.value?.data;
    if (data == null || data.isEmpty) {
      return const Center(child: NotData());
    }

    final selectedBank = data[controller.isSeletIndexBank.value];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBankChipsList(data, size),
        const SizedBox(height: 10),
        _buildBankQrWithDownload(selectedBank, size),
        const SizedBox(height: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Bank Name', selectedBank?.bankName),
            _buildInfoRow('Owner Name', selectedBank?.ownerName),
            _buildInfoRow('Account KHR', selectedBank?.accountKhr),
            _buildInfoRow('Account USD', selectedBank?.accountUsd),
          ],
        ),
      ],
    );
  }

  Widget _buildBankChipsList(List data, Size size) {
    return SizedBox(
      width: size.width,
      height: 53,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: List.generate(data.length, (index) {
          final item = data[index];
          return Padding(
            padding: const EdgeInsets.all(5),
            child: Obx(() {
              final isSelected = controller.isSeletIndexBank.value == index;
              return ElevatedButton(
                onPressed: () => controller.setIndexBanks(index),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: isSelected
                      ? AppColors.successDark2Color
                      : AppColors.bgLight,
                  padding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 30,
                  ),
                ),
                child: Text(
                  item?.bankName?.toString() ?? 'N/A',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : AppColors.successDark2Color,
                  ),
                ),
              );
            }),
          );
        }),
      ),
    );
  }

  Widget _buildBankQrWithDownload(dynamic bank, Size size) {
    return Stack(
      children: [
        SizedBox(
          width: size.width,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CachedNetworkImage(
              imageUrl: bank?.qrImageUrl?.toString() ?? '',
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
                      if (bank?.qrImageUrl != null) {
                        controller.downloadQRBank(bank.qrImageUrl.toString());
                      }
                    },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.successDark2Color,
                padding: EdgeInsets.zero,
              ),
              child: Obx(
                () => IndexedStack(
                  index: controller.isDownloading.value ? 0 : 1,
                  children: [
                    Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: AppColors.danger,
                        size: 25,
                      ),
                    ),
                    const Center(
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
  }

  // ---------------------------------------------------------------------
  // Section: PayWay (KHQR) payment
  // ---------------------------------------------------------------------
  Widget _buildPayWayPayment(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Divider(color: AppColors.successDark2Color),
            Form(
              key: controller.formKey2,
              child: Column(
                children: [
                  _buildAmountCurrencyFields(),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSubmitButton(controller.submitPayWayl),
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

  /// Amount + currency inputs, shared between the manual and PayWay forms.
  Widget _buildAmountCurrencyFields() {
    return Column(
      children: [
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
              return "សូមបញ្ចូលចំនួនទឹកប្រាក់";
            }
            return null;
          },
        ),
        const SizedBox(height: 10),
        PickSelectOptionTextField(
          controller: controller.currencyController,
          label: "ប្រភេទទឹកប្រាក់",
          errorText: controller.currencyError.value,
          items: const ['khr', 'usd'],
        ),
      ],
    );
  }

  /// Submit button shared by both forms. [onSubmit] is the controller
  /// method to call (e.g. controller.submitPayManual / submitPayWayl).
  Widget _buildSubmitButton(VoidCallback onSubmit) {
    return Obx(
      () => ElevatedButton(
        onPressed: controller.isLoading.value
            ? null
            : () {
                onSubmit();
                FocusManager.instance.primaryFocus?.unfocus();
              },
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: AppColors.successDark2Color,
          padding: const EdgeInsets.all(11),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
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
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.successDark2Color,
                      ),
                      backgroundColor: AppColors.successDarkColor,
                      strokeWidth: 3,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "កំពុងផ្ទុក...",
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
    );
  }

  /// A "Label: Value" row used in the bank account details block.
  Widget _buildInfoRow(String label, String? value) {
    return Text.rich(
      TextSpan(
        text: '$label: ',
        style: GoogleFonts.poppins(fontSize: 16),
        children: [
          TextSpan(
            text: value ?? 'N/A',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.successDark2Color,
            ),
          ),
        ],
      ),
    );
  }
}
