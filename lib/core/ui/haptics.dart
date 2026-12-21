import 'package:flutter/services.dart';

abstract final class Haptics {
  Haptics._();

  static void light() {
    HapticFeedback.lightImpact();
  }
}
