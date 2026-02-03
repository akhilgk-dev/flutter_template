import 'package:get/get.dart';
import 'package:template_app/features/bottom_nav/bottom_nav_view.dart';
import 'package:template_app/features/bottom_nav/profile/profile_screen.dart';
import '../features/splash/view/splash_page.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String bottomNav = '/bottomNav';
  static const String profile = '/profile';

  static final List<GetPage> pages = [
    GetPage(name: splash, page: () => const SplashPage()),
    GetPage(name: bottomNav, page: () => const BottomNavView()),
    GetPage(
      name: profile,
      page: () {
        final args = Get.arguments as String; // Retrieve the string argument
        return ProfileScreen(title: args);
      },
    ),
  ];
}
