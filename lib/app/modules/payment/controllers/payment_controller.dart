// ignore_for_file: unnecessary_brace_in_string_interps, strict_top_level_inference

import 'dart:async';
import 'dart:io';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/bank_model.dart';
import 'package:app_school_dorm/app/data/models/pay_way_model.dart';
import 'package:app_school_dorm/app/data/services/image_download_service.dart';
import 'package:app_school_dorm/app/data/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentController extends GetxController {
  final StorageService _storageService = StorageService();
  final imageService = ImageDownloadService();
  final GlobalKey<FormState> formKey1 = GlobalKey<FormState>();
  final GlobalKey<FormState> formKey2 = GlobalKey<FormState>();
  late TextEditingController amountController = TextEditingController();
  late TextEditingController currencyController = TextEditingController(
    text: 'khr',
  );
  late TextEditingController fileController = TextEditingController();
  final isLoading = false.obs;
  final amountError = ''.obs;
  final currencyError = ''.obs;
  final fileError = ''.obs;
  final RxList pages = ['Manual', 'Pay Way'].obs;
  final isSelectIndexPage = 0.obs;
  final isSeletIndexBank = 0.obs;
  //  ---------------------
  var receiptPath = ''.obs;
  var receiptFile = Rxn<File>();
  var isDownloading = false.obs;
  var downloadProgress = 0.0.obs;

  final RxList<BankModel> banks = [
    BankModel(
      id: 1,
      bankName: "ABA",
      ownerName: "SOVANNA MAN",
      accountUsd: "0000000000000",
      accountKhr: "0000000000000",
      colorTheme: "blue",
      qrImage: "bank_qr/LlkE3jEV6nXTIVQup91auT8Vl7l2P6tzsidSBmuX.png",
      isActive: true,
      createdAt: DateTime.parse("2026-06-12T00:52:09.000000Z"),
      updatedAt: DateTime.parse("2026-06-12T00:52:09.000000Z"),
      qrImageUrl:
          "https://itdevcoding.com/bank_qr/LlkE3jEV6nXTIVQup91auT8Vl7l2P6tzsidSBmuX.png",
    ),
    BankModel(
      id: 2,
      bankName: "Wing",
      ownerName: "SOVANNA MAN",
      accountUsd: "0000000000000001",
      accountKhr: "0000000000000001",
      colorTheme: "green",
      qrImage: "bank_qr/B0RVXStOX3Epl7B61CgoUHPjAhEb9fHO6yHfIQLH.jpg",
      isActive: true,
      createdAt: DateTime.parse("2026-06-12T00:53:04.000000Z"),
      updatedAt: DateTime.parse("2026-06-12T00:53:04.000000Z"),
      qrImageUrl:
          "https://itdevcoding.com/bank_qr/B0RVXStOX3Epl7B61CgoUHPjAhEb9fHO6yHfIQLH.jpg",
    ),
    BankModel(
      id: 3,
      bankName: "Vattanak",
      ownerName: "SOVANNA MAN",
      accountUsd: "000000000000001",
      accountKhr: "000000000000001",
      colorTheme: "blue",
      qrImage: "bank_qr/tgEPa9PHu8UM26Qb37saHzR7kVZS31xV05qikS4r.png",
      isActive: true,
      createdAt: DateTime.parse("2026-06-12T09:01:33.000000Z"),
      updatedAt: DateTime.parse("2026-06-12T09:01:33.000000Z"),
      qrImageUrl:
          "https://itdevcoding.com/bank_qr/tgEPa9PHu8UM26Qb37saHzR7kVZS31xV05qikS4r.png",
    ),
    BankModel(
      id: 4,
      bankName: "Vattanak\$",
      ownerName: "SOVANNA MAN",
      accountUsd: "052525250454122",
      accountKhr: "05252525045412",
      colorTheme: "yellow",
      qrImage: "bank_qr/1781417856_photo_2026-06-05_16-02-39.jpg",
      isActive: true,
      createdAt: DateTime.parse("2026-06-14T06:16:53.000000Z"),
      updatedAt: DateTime.parse("2026-06-14T06:17:36.000000Z"),
      qrImageUrl:
          "https://itdevcoding.com/bank_qr/1781417856_photo_2026-06-05_16-02-39.jpg",
    ),
  ].obs;
  final Rx<PaywayModel> payway = PaywayModel(
    amount: "100",
    isCurrency: "khr",
    idCard: "ksit-001",
    bakongName: "SOVANNA MAN",
    qrString:
        "00020101021229200016sovanna_man@bkrt52045999530311654031005802KH5911SOVANNA MAN6010Phnom Penh99170013178188438736863044D53",
    md5: "e2ab401e90406f6c81071d0417db96dd",
    deeplink:
        "https://bakong.nbc.gov.kh/qr?data=00020101021229200016sovanna_man%40bkrt52045999530311654031005802KH5911SOVANNA+MAN6010Phnom+Penh99170013178188438736863044D53",
  ).obs;
  final times = 10.obs;
  Timer? _timer;
  // --------------------------
  @override
  void onInit() async {
    final isCheck = _storageService.getBool('isBoolAnnount') ?? false;
    print(isCheck);
    if (!isCheck) {
      Future.delayed(Duration(seconds: 5), () {
        openMessage();
        startCountdown();
      });
    } else {
      Get.back();
    }

    amountController = TextEditingController();
    currencyController = TextEditingController(text: 'khr');
    fileController = TextEditingController();
    amountError.value = '';
    currencyError.value = '';
    fileError.value = '';
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    isSelectIndexPage.value = 0;
    amountController.dispose();
    currencyController.text = 'khr';
    fileController.dispose();
    amountError.value = '';
    currencyError.value = '';
    fileError.value = '';
    super.onClose();
  }

  void setPayMode(index) {
    isSelectIndexPage.value = index;
  }

  void setIndexBanks(index) {
    isSeletIndexBank.value = index;
  }

  String? validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      amountError.value = 'Amount is required';
      return amountError.value;
    }

    amountError.value = '';
    return null;
  }

  String? validateCurrency(String? value) {
    if (value == null || value.isEmpty) {
      currencyError.value = 'Currency is required';
      return currencyError.value;
    }
    amountError.value = '';
    return null;
  }

  String? validateFile(String? value) {
    if (value == null || value.isEmpty) {
      fileError.value = 'File is required';
      return fileError.value;
    }
    fileError.value = '';
    return null;
  }

  // validate
  bool validateFormPayManaul() {
    final isValidatAmount = validateAmount(amountController.text) == null;
    // final isValidatCurrency = validateCurrency(currencyController.text) == null;
    final isValidatFile = validateFile(fileController.text) == null;
    // && isValidatCurrency && isValidatFile
    return isValidatAmount && isValidatFile;
  }

  bool validateFormPayWay() {
    final isValidatAmount = validateAmount(amountController.text) == null;
    final isValidatCurrency = validateCurrency(currencyController.text) == null;
    return isValidatAmount && isValidatCurrency;
  }

  void resetForm() {
    amountController.clear();
    currencyController.clear();
    fileController.clear();
    amountError.value = '';
    currencyError.value = '';
    fileError.value = '';
  }

  void submitPayManual() {
    final isValid = validateFormPayManaul();

    if (!isValid) {
      Get.snackbar(
        'Error',
        'Please fill all fields correctly',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      return;
    }
    print(
      'Data is: Amount:${amountController.text}, Currency:${currencyController.text}, File:${fileController.text}',
    );

    resetForm();
  }

  void submitPayWayl() {
    final isValid = validateFormPayWay();

    if (!isValid) {
      Get.snackbar(
        'Error',
        'Please fill all fields correctly',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      return;
    }
    print("Pay Way");
  }

  Future<void> downloadQRBank(String receiptUrl) async {
    if (isDownloading.value) return;

    isDownloading.value = true;
    downloadProgress.value = 0.0;

    try {
      String fileName = 'receipt_${DateTime.now().millisecondsSinceEpoch}.jpg';

      // ✅ ដាក់ឱ្យដាច់ក្នុង Downloads
      final file = await imageService.downloadImageToDownloads(
        imageUrl: receiptUrl,
        fileName: fileName,
        onReceiveProgress: (received, total) {
          downloadProgress.value = (received / total);
        },
      );

      if (file != null) {
        receiptFile.value = file;
        receiptPath.value = file.path;

        Get.snackbar(
          'Success',
          'រូបភាពរក្សាទុកដោយជោគជ័យ\n$fileName',
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 3),
        );
      } else {
        Get.snackbar('Error', 'មិនអាចរក្សាទុក');
      }
    } catch (e) {
      Get.snackbar('Error', 'មិនអាចទាញយក: $e');
    } finally {
      isDownloading.value = false;
    }
  }

  Future<void> openMessage() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.dialog(
        barrierDismissible: false,
        AlertDialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          backgroundColor: Colors.white,
          titlePadding: const EdgeInsets.all(0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          title: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.successDark2Color,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(
                        "បញ្ជាក់មុនពេលបង់ប្រាក់",
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: -60,
                right: 0,
                left: 0,
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Get.width),
                        color: AppColors.successDark2Color,
                        border: Border.all(color: Colors.white),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            spreadRadius: 7,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.info_outline,
                            color: AppColors.successDark2Color,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "👉សូមពិនិត្យឲ្យបានច្បាស់លាស់នូវចំណុចខាងក្រោមមុនពេលបង់ប្រាក់",
                textAlign: TextAlign.left,
                style: GoogleFonts.kantumruyPro(fontSize: 18),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Get.width),
                      color: AppColors.successDark2Color.withValues(alpha: 0.1),
                      border: Border.all(
                        color: AppColors.successDark2Color,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '១',
                        style: GoogleFonts.kantumruyPro(
                          fontWeight: FontWeight.w600,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text.rich(
                    TextSpan(
                      text: 'សូមពិនិត្យ',
                      style: GoogleFonts.kantumruyPro(fontSize: 16),
                      children: [
                        TextSpan(
                          text: ' ចំនួនទឹកប្រាក់ ',
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        TextSpan(
                          text: 'ឲ្យត្រឹមត្រូវមុនពេលបង់',
                          style: GoogleFonts.kantumruyPro(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // -----------
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.successDark2Color.withValues(alpha: 0.1),
                      border: Border.all(
                        color: AppColors.successDark2Color,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '២',
                        style: GoogleFonts.kantumruyPro(
                          fontWeight: FontWeight.w600,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 5),

                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'ប្រសិនបើបង់ដោយ',
                        style: GoogleFonts.kantumruyPro(fontSize: 16),
                        children: [
                          TextSpan(
                            text: ' ដៃ ',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text:
                                'សូម Upload វិក្កយបត្រ (receipt) ឲ្យបានច្បាស់',
                            style: GoogleFonts.kantumruyPro(fontSize: 16),
                          ),
                        ],
                      ),
                      softWrap: true,
                    ),
                  ),
                ],
              ),

              // -----------
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.successDark2Color.withValues(alpha: 0.1),
                      border: Border.all(
                        color: AppColors.successDark2Color,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '៣',
                        style: GoogleFonts.kantumruyPro(
                          fontWeight: FontWeight.w600,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 5),

                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'ប្រសិនបើបង់ដោយ',
                        style: GoogleFonts.kantumruyPro(fontSize: 16),
                        children: [
                          TextSpan(
                            text: ' PayWay ',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: 'សូមមិនបិទ browser រហូតដល់ការបង់ប្រាក់បញ្ចប់',
                            style: GoogleFonts.kantumruyPro(fontSize: 16),
                          ),
                        ],
                      ),
                      softWrap: true,
                    ),
                  ),
                ],
              ),
              // -----------
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.successDark2Color.withValues(alpha: 0.1),
                      border: Border.all(
                        color: AppColors.successDark2Color,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '៤',
                        style: GoogleFonts.kantumruyPro(
                          fontWeight: FontWeight.w600,
                          color: AppColors.successDark2Color,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 5),

                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'ព័ត៌មានបង់ប្រាក់នឹងត្រូវបានពិនិត្យដោយ',
                        style: GoogleFonts.kantumruyPro(fontSize: 16),
                        children: [
                          TextSpan(
                            text: ' អ្នកគ្រប់គ្រង ',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: 'ប្រសិនបើមានបញ្ហា សូមទាក់ទង Admin',
                            style: GoogleFonts.kantumruyPro(fontSize: 16),
                          ),
                        ],
                      ),
                      softWrap: true,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Container(
                width: Get.width,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // span load count down
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppColors.successDark2Color.withValues(
                            alpha: 0.1,
                          ),
                          border: Border.all(
                            color: AppColors.successDark2Color,
                            width: 2,
                          ),
                        ),
                      ),
                      // End span load count down
                      const SizedBox(width: 5),

                      Expanded(
                        child: Obx(
                          () => Text.rich(
                            TextSpan(
                              text: 'សារនឹងបិទស្វ័យប្រវត្តិក្នុងរយៈពេល ',
                              style: GoogleFonts.kantumruyPro(fontSize: 16),
                              children: [
                                TextSpan(
                                  text: ' ${times.value} ',
                                  style: GoogleFonts.kantumruyPro(
                                    fontSize: 24,
                                    color: AppColors.danger,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: 'វិនាទី',
                                  style: GoogleFonts.kantumruyPro(fontSize: 16),
                                ),
                              ],
                            ),
                            softWrap: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  void startCountdown() {
    _timer?.cancel();

    times.value = 10;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (times.value == 0) {
        timer.cancel();
        Get.back();
      } else {
        times.value--;
      }
    });
  }
}
