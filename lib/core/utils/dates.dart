import 'package:intl/intl.dart';

abstract final class Dates {
  Dates._();

  static String today({
    DateTime? date,
    String pattern = 'y-MM-dd',
    String? locale,
  }) {
    return DateFormat(pattern, locale).format(date ?? DateTime.now());
  }

  static String formatTime(DateTime dateTime, {String? locale}) {
    return DateFormat.jm(locale).format(dateTime);
  }
}
