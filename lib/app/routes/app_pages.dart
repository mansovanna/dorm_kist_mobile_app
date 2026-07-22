import 'package:get/get.dart';

import '../modules/announcement_detail/bindings/announcement_detail_binding.dart';
import '../modules/announcement_detail/views/announcement_detail_view.dart';
import '../modules/annoutcement/bindings/annoutcement_binding.dart';
import '../modules/annoutcement/views/annoutcement_view.dart';
import '../modules/connection_internet/bindings/connection_internet_binding.dart';
import '../modules/connection_internet/views/connection_internet_view.dart';
import '../modules/history_leaves/bindings/history_leaves_binding.dart';
import '../modules/history_leaves/views/history_leaves_view.dart';
import '../modules/history_payment/bindings/history_payment_binding.dart';
import '../modules/history_payment/views/history_payment_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/infos/bindings/infos_binding.dart';
import '../modules/infos/views/infos_view.dart';
import '../modules/layout/bindings/layout_binding.dart';
import '../modules/layout/views/layout_view.dart';
import '../modules/leave_request/bindings/leave_request_binding.dart';
import '../modules/leave_request/views/leave_request_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/payment/bindings/payment_binding.dart';
import '../modules/payment/views/payment_view.dart';
import '../modules/payment_detail/bindings/payment_detail_binding.dart';
import '../modules/payment_detail/views/payment_detail_view.dart';
import '../modules/pdf_viewer/bindings/pdf_viewer_binding.dart';
import '../modules/pdf_viewer/views/pdf_viewer_view.dart';
import '../modules/policy/bindings/policy_binding.dart';
import '../modules/policy/views/policy_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/server/bindings/server_binding.dart';
import '../modules/server/views/server_view.dart';
import '../modules/signup/bindings/signup_binding.dart';
import '../modules/signup/views/signup_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/staffs/bindings/staffs_binding.dart';
import '../modules/staffs/views/staffs_view.dart';
import '../modules/stays/bindings/stays_binding.dart';
import '../modules/stays/views/stays_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.LAYOUT,
      page: () => const LayoutView(),
      binding: LayoutBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.PAYMENT,
      page: () => PaymentView(),
      binding: PaymentBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.LEAVE_REQUEST,
      page: () => const LeaveRequestView(),
      binding: LeaveRequestBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.STAYS,
      page: () => StaysView(),
      binding: StaysBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.STAFFS,
      page: () => const StaffsView(),
      binding: StaffsBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.ANNOUNCEMENT,
      page: () => const AnnoutcementView(),
      binding: AnnoutcementBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.HISTORY_LEAVES,
      page: () => HistoryLeavesView(),
      binding: HistoryLeavesBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.HISTORY_PAYMENT,
      page: () => HistoryPaymentView(),
      binding: HistoryPaymentBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.POLICY,
      page: () => const PolicyView(),
      binding: PolicyBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.INFOS,
      page: () => InfosView(),
      binding: InfosBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.ANNOUNCEMENT_DETAIL,
      page: () => const AnnouncementDetailView(),
      binding: AnnouncementDetailBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.PAYMENT_DETAIL,
      page: () => const PaymentDetailView(),
      binding: PaymentDetailBinding(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: _Paths.PDF_VIEWER,
      page: () => const PdfViewerView(),
      binding: PdfViewerBinding(),
    ),
    GetPage(
      name: _Paths.SERVER,
      page: () => const ServerView(),
      binding: ServerBinding(),
      children: [
        GetPage(
          name: _Paths.SERVER,
          page: () => const ServerView(),
          binding: ServerBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.CONNECTION_INTERNET,
      page: () => const ConnectionInternetView(),
      binding: ConnectionInternetBinding(),
    ),
  ];
}
