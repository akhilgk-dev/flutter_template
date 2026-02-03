import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en': {
      'app_name': 'My Application',
      'home': 'Home',
      'settings': 'Settings',
      'logout': 'Logout',
    },
    'ar': {
      'app_name': 'تطبيقي',
      'home': 'الرئيسية',
      'settings': 'الإعدادات',
      'logout': 'تسجيل الخروج',
    },
  };
}
