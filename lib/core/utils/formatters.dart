import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

abstract final class Formatters {
  Formatters._();

  static String number(num value, {int decimals = 2, String? locale}) {
    if (decimals < 0) {
      throw ArgumentError.value(decimals, 'decimals', 'Cannot be negative.');
    }

    final formatter = NumberFormat.decimalPattern(locale)
      ..minimumFractionDigits = 0
      ..maximumFractionDigits = decimals;
    return formatter.format(value);
  }

  static String fileSize(int bytes, {String? locale}) {
    if (bytes <= 0) return '0 B';

    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    var size = bytes.toDouble();
    var unitIndex = 0;

    while (size >= 1024 && unitIndex < units.length - 1) {
      size /= 1024;
      unitIndex++;
    }

    return '${number(size, locale: locale)} ${units[unitIndex]}';
  }

  /// Creates a text input formatter using an app-provided character pattern.
  /// This lets each app choose the scripts and symbols it accepts.
  static TextInputFormatter allowPattern(RegExp pattern) {
    return FilteringTextInputFormatter.allow(pattern);
  }
}
