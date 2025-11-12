import 'package:flutter/material.dart';

import '../modules/admin_auth/screens/admin_login_screen.dart';
import '../modules/announcements/screens/announcement_management_screen.dart';
import '../modules/announcements/screens/create_announcement_screen.dart';
import '../modules/announcements/screens/user_announcements_screen.dart';
import '../modules/dashboard/screens/admin_dashboard_screen.dart';
import '../modules/dashboard/screens/user_dashboard_screen.dart';
import '../modules/products/screens/add_category_screen.dart';
import '../modules/products/screens/category_products_screen.dart';
import '../modules/products/screens/product_management_screen.dart';
import '../modules/products/screens/user_product_list_screen.dart';
import '../modules/sign_in/screens/otp_verification_screen.dart';
import '../modules/sign_in/screens/sign_in_screen.dart';
import '../modules/splash/screens/splash_screen.dart';
import 'route_names.dart';

class AppNavigator {
  AppNavigator._();

  static final navigatorKey = GlobalKey<NavigatorState>();
  static final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  static Route<dynamic> generateRoutes(RouteSettings settings) {
    return PageRouteBuilder(
      transitionDuration: settings.name == RouteNames.signInScreen
          ? const Duration(seconds: 1)
          : const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return getScreenByName(settings.name, settings.arguments);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          alwaysIncludeSemantics: true,
          opacity: animation,
          child: child,
        );
      },
    );
  }

  static dynamic getScreenByName(String? name, Object? arguments) {
    switch (name) {
      case RouteNames.splashScreen:
        return const SplashScreen();
      case RouteNames.signInScreen:
        return const SignInScreen();
      case RouteNames.userAnnouncementsScreen:
        return const UserAnnouncementsScreen();
      case RouteNames.createAnnouncementScreen:
        return const CreateAnnouncementScreen();
      case RouteNames.addCategoryScreen:
        return const AddCategoryScreen();
      case RouteNames.adminDashboardScreen:
        return const AdminDashboardScreen();
      case RouteNames.announcementManagementScreen:
        return const AnnouncementManagementScreen();
      case RouteNames.productManagementScreen:
        return const ProductManagementScreen();
      case RouteNames.userDashboardScreen:
        return const UserDashboardScreen();
      case RouteNames.adminLoginScreen:
        return const AdminLoginScreen();
      case RouteNames.otpVerificationScreen:
        final phoneNumber = arguments as String;
        return OtpVerificationScreen(
          phoneNumber: phoneNumber,
        );
      case RouteNames.categoryProductsScreen:
        final categoryName = arguments as String;
        return CategoryProductsScreen(
          categoryName: categoryName,
        );
      case RouteNames.userProductListScreen:
        final categoryName = arguments as String;
        return UserProductListScreen(
          categoryName: categoryName,
        );

      default:
        return const SplashScreen();
    }
  }
}
