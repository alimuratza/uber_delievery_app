import 'package:get/get.dart';
import '../views/screens/splash_screen.dart';
import '../views/screens/onboarding_screen.dart';
import '../views/screens/home_screen_v2.dart';
import '../views/screens/new_delivery_screen.dart';
import '../views/screens/active_deliveries_screen.dart';
import '../views/screens/delivery_tracking_screen.dart';
import '../views/screens/wallet_screen.dart';
import '../views/screens/profile_screen.dart';
import '../views/screens/login_screen.dart';
import '../views/screens/signup_screen.dart';
import '../views/screens/forgot_password_screen.dart';
import '../views/screens/otp_verification_screen.dart';
import '../views/screens/reset_password_screen.dart';
import '../views/screens/delivery_history_screen.dart';
import '../views/screens/delivery_detail_screen.dart';
import '../views/screens/schedule_delivery_screen.dart';
import '../views/screens/addresses_screen.dart';
import '../views/screens/payment_methods_screen.dart';
import '../views/screens/notifications_screen.dart';
import '../views/screens/support_center_screen.dart';
import '../views/screens/settings_screen.dart';
import '../views/screens/coupons_screen.dart';
import '../views/screens/driver_profile_screen.dart';
import '../views/screens/analytics_screen.dart';
import '../views/screens/earnings_screen.dart';
import '../views/screens/operations_screen.dart';
import '../views/screens/team_screen.dart';
import '../views/screens/admin_dashboard_screen.dart';
import '../views/screens/finance_screen.dart';
import '../views/screens/support_ops_screen.dart';
import '../views/screens/operations_table_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String newDelivery = '/new-delivery';
  static const String activeDeliveries = '/active-deliveries';
  static const String deliveryTracking = '/delivery-tracking';
  static const String wallet = '/wallet';
  static const String profile = '/profile';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String resetPassword = '/reset-password';
  static const String deliveryHistory = '/delivery-history';
  static const String deliveryDetail = '/delivery-detail';
  static const String scheduleDelivery = '/schedule-delivery';
  static const String addresses = '/addresses';
  static const String paymentMethods = '/payment-methods';
  static const String notifications = '/notifications';
  static const String supportCenter = '/support-center';
  static const String settings = '/settings';
  static const String coupons = '/coupons';
  static const String driverProfile = '/driver-profile';
  static const String analytics = '/analytics';
  static const String earnings = '/earnings';
  static const String operations = '/operations';
  static const String team = '/team';
  static const String adminDashboard = '/admin-dashboard';
  static const String finance = '/finance';
  static const String supportOps = '/support-ops';
  static const String operationsTable = '/operations-table';

  static final routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: onboarding,
      page: () => const OnboardingScreen(),
    ),
    GetPage(
      name: home,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: newDelivery,
      page: () => const NewDeliveryScreen(),
    ),
    GetPage(
      name: activeDeliveries,
      page: () => const ActiveDeliveriesScreen(),
    ),
    GetPage(
      name: deliveryTracking,
      page: () => const DeliveryTrackingScreen(),
    ),
    GetPage(
      name: wallet,
      page: () => const WalletScreen(),
    ),
    GetPage(
      name: profile,
      page: () => const ProfileScreen(),
    ),
    GetPage(
      name: login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: signup,
      page: () => const SignupScreen(),
    ),
    GetPage(
      name: forgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: otpVerification,
      page: () => const OtpVerificationScreen(),
    ),
    GetPage(
      name: resetPassword,
      page: () => const ResetPasswordScreen(),
    ),
    GetPage(
      name: deliveryHistory,
      page: () => const DeliveryHistoryScreen(),
    ),
    GetPage(
      name: deliveryDetail,
      page: () => const DeliveryDetailScreen(),
    ),
    GetPage(
      name: scheduleDelivery,
      page: () => const ScheduleDeliveryScreen(),
    ),
    GetPage(
      name: addresses,
      page: () => const AddressesScreen(),
    ),
    GetPage(
      name: paymentMethods,
      page: () => const PaymentMethodsScreen(),
    ),
    GetPage(
      name: notifications,
      page: () => const NotificationsScreen(),
    ),
    GetPage(
      name: supportCenter,
      page: () => const SupportCenterScreen(),
    ),
    GetPage(
      name: settings,
      page: () => const SettingsScreen(),
    ),
    GetPage(
      name: coupons,
      page: () => const CouponsScreen(),
    ),
    GetPage(
      name: driverProfile,
      page: () => const DriverProfileScreen(),
    ),
    GetPage(
      name: analytics,
      page: () => const AnalyticsScreen(),
    ),
    GetPage(
      name: earnings,
      page: () => const EarningsScreen(),
    ),
    GetPage(
      name: operations,
      page: () => const OperationsScreen(),
    ),
    GetPage(
      name: team,
      page: () => const TeamScreen(),
    ),
    GetPage(
      name: adminDashboard,
      page: () => const AdminDashboardScreen(),
    ),
    GetPage(
      name: finance,
      page: () => const FinanceScreen(),
    ),
    GetPage(
      name: supportOps,
      page: () => const SupportOpsScreen(),
    ),
    GetPage(
      name: operationsTable,
      page: () => const OperationsTableScreen(),
    ),
  ];
}
