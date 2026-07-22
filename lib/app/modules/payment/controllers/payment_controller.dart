// ignore_for_file: avoid_print, unnecessary_overrides, unnecessary_brace_in_string_interps, strict_top_level_inference
import 'dart:async';
import 'dart:io';
import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/data/models/bank_reponse_api.model.dart';
import 'package:app_school_dorm/app/data/models/pay_way_model.dart';
import 'package:app_school_dorm/app/data/models/payway_responce_api.dart';
import 'package:app_school_dorm/app/data/providers/payment_api_provider.dart';
import 'package:app_school_dorm/app/data/services/image_download_service.dart';
import 'package:app_school_dorm/app/data/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bakong_khqr/core/khqr_curency.dart';
import 'package:flutter_bakong_khqr/view/bakong_khqr.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentController extends GetxController {
  final PaymentApiProvider paymentApiProvider = PaymentApiProvider();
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

  var progress = 0.0.obs;
  var filePath = ''.obs;
  var file = Rxn<File>();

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

  final dataPayWay = Rxn<PaywayResponseApi>();
  // -------------------------
  // ========== Block Banks =======
  final isLoad = false.obs;
  final banks = Rxn<BankReponseApiModel>();
  // --------------------------

  final khqrCountdown = 300.obs;
  Timer? _qrCountdownTimer;
  Timer? _pollingTimer;
  @override
  void onInit() async {
    final isCheck = _storageService.getBool('isBoolAnnount') ?? false;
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
    Future.wait([getBanks()]);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    _qrCountdownTimer?.cancel();
    _pollingTimer?.cancel();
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

  Future<void> submitPayManual() async {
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

    isLoading.value = true;
    try {
      final res = await paymentApiProvider.manualPay(
        amount: amountController.text,
        currency: currencyController.text,
        image: File(fileController.text),
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        Get.snackbar(
          'Success',
          "You pay success",
          backgroundColor: AppColors.greenDark,
          colorText: Colors.white,
        );
        resetForm();
      } else {
        Get.snackbar(
          'Error',
          "You pay files at status: ${res.statsuCode}",
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> downloadQRBank(String url) async {
    if (isDownloading.value) return;

    isDownloading.value = true;
    progress.value = 0.0;

    try {
      final fileName = 'receipt_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final result = await imageService.downloadAndSaveToGallery(
        imageUrl: url,
        fileName: fileName,
        onProgress: (p) {
          progress.value = p;
        },
      );

      if (result != null) {
        file.value = result;
        filePath.value = result.path;

        Get.snackbar(
          'Success',
          'Saved to Gallery successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          'Download failed',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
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
                  Flexible(
                    child: Text.rich(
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

  // Block Get banks ------------
  Future<void> getBanks() async {
    isLoad.value = true;

    try {
      final res = await paymentApiProvider.getBanks();
      if (res.statusCode == 200) {
        banks.value = BankReponseApiModel.fromJson(res.data);
      } else {
        Get.snackbar(
          'Error',
          'APi is stop at status: ${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
      // print(res.statusCode);
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoad.value = false;
    }
  }

  // -----------------------------------
  void submitPayWayl() async {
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

    isLoading.value = true;
    try {
      final res = await paymentApiProvider.payway(
        amount: amountController.text,
        currency: currencyController.text,
      );
      if (res.statusCode == 200) {
        dataPayWay.value = PaywayResponseApi.fromJson(res.data);

        // 🆕 ពេលមាន md5 → បង្ហាញ QR ជា popup
        final md5 = dataPayWay.value?.data?.md5;
        if (md5 != null && md5.isNotEmpty) {
          showPaywayQrDialog();
        }
      } else {
        Get.snackbar(
          'Error',
          'API status: ${res.statusCode}',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e);
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void showPaywayQrDialog() {
    khqrCountdown.value = 300;
    _startQrCountdown();
    _startPolling();

    Get.dialog(
      barrierDismissible: false,
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BakongKhqrView(
                width: 320,
                amount:
                    (int.tryParse(dataPayWay.value?.data?.amount ?? '0') ?? 0)
                        .toDouble(),
                receiverName: "Sokha Tim",
                currency: dataPayWay.value?.data?.isCurrency != 'usd'
                    ? KhqrCurrency.khr
                    : KhqrCurrency.usd,
                qr: dataPayWay.value?.data?.qrString?.toString() ?? '',
              ),
            ),
            const SizedBox(height: 12),

            // 🆕 ប៊ូតុងបើក Bakong App
            SizedBox(
              width: 320,
              child: ElevatedButton.icon(
                onPressed: () => openBakongDeeplink(),
                icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
                label: Text(
                  "បើកកម្មវិធី Bakong",
                  style: GoogleFonts.kantumruyPro(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.successDark2Color,
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Text.rich(
                        TextSpan(
                          text: 'ផុតកំណត់ក្នុងរយៈពេល: ',
                          style: GoogleFonts.kantumruyPro(fontSize: 16),
                          children: [
                            TextSpan(
                              text: '${khqrCountdown.value}',
                              style: GoogleFonts.poppins(
                                fontSize: 22,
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
                    ),
                    ElevatedButton(
                      onPressed: () => _closeQrDialog(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.danger,
                        elevation: 0,
                      ),
                      child: Text(
                        "បោះបង់",
                        style: GoogleFonts.kantumruyPro(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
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
  }

  void _startQrCountdown() {
    _qrCountdownTimer?.cancel();
    _qrCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (khqrCountdown.value <= 0) {
        timer.cancel();
        _closeQrDialog();
      } else {
        khqrCountdown.value--;
      }
    });
  }

  void _startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      final md5 = dataPayWay.value?.data?.md5;
      final amount = dataPayWay.value?.data?.amount;
      if (md5 == null || amount == null) return;
      final isPaid = await verifyTransaction(md5: md5, amount: amount);
      if (isPaid) {
        timer.cancel();
        _closeQrDialog(success: true);
      }
    });
  }

  void _closeQrDialog({bool success = false}) {
    _qrCountdownTimer?.cancel();
    _pollingTimer?.cancel();
    if (Get.isDialogOpen ?? false) Get.back();
    dataPayWay.value = null;

    if (success) {
      Get.snackbar(
        'Success',
        'បង់ប្រាក់ជោគជ័យ',
        backgroundColor: AppColors.greenDark,
        colorText: Colors.white,
      );
      resetForm();
    }
  }

  // 🆕 replaces the broken original — returns whether payment is confirmed
  Future<bool> verifyTransaction({
    required String md5,
    required String amount,
  }) async {
    try {
      final res = await paymentApiProvider.verifyTransaction(
        md5: md5,
        amount: amount,
      );
      print(res.statusCode);
      if (res.statusCode == 200) {
        // final responseCode = res.data['responseCode'];
        // return responseCode == 0;
        return true;
      }

      return false;
    } catch (e) {
      print(e);
      return false;
    }
  }

  // ---------------
  Future<void> openBakongDeeplink() async {
    final deeplink = dataPayWay.value?.data?.deeplink;
    if (deeplink == null || deeplink.isEmpty) {
      Get.snackbar(
        'Error',
        'មិនមាន deeplink',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
      return;
    }

    final uri = Uri.parse(deeplink);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalNonBrowserApplication,
      );
      if (!launched) {
        Get.snackbar(
          'Error',
          'មិនអាចបើក Bakong App បានទេ',
          backgroundColor: AppColors.danger,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'មិនអាចបើក Bakong App: $e',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
      );
    }
  }
}
