import 'package:intl/intl.dart';

class StringUtils {
  // Format amount with currency symbol
  static String formatAmount(
    double amount, {
    String locale = 'en_US',
    String symbol = '',
  }) {
    final format = NumberFormat.currency(locale: locale, symbol: symbol);
    return format.format(amount);
  }

  // Capitalize the first letter of a string
  static String capitalize(String? text) {
    if (text == null || text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1);
  }

  // Safely handle null strings
  static String safeString(String? text) {
    return text ?? '';
  }
}
