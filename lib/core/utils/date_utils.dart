import 'package:intl/intl.dart';

class DateUtilsHelper {
  // Format date with a custom format
  static String formatDate(DateTime date, {String format = 'yMMMd'}) {
    return DateFormat(format).format(date);
  }

  // Format time with a custom format
  static String formatTime(DateTime date, {String format = 'jm'}) {
    return DateFormat(format).format(date);
  }

  // Example usage:
  // formatDate(DateTime.now(), format: 'yyyy-MM-dd')
  // formatTime(DateTime.now(), format: 'HH:mm:ss')
}
