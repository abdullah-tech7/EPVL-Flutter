abstract final class Validators {
  Validators._();

  static bool isEmail(String text) {
    final value = text.trim();
    if (value.isEmpty) return false;

    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value);
  }

  static bool isNumber(String text) {
    final value = text.trim();
    if (value.isEmpty) return false;

    final number = double.tryParse(value);
    return number != null && number.isFinite;
  }

  static bool isInt(String text) {
    final value = text.trim();
    if (value.isEmpty) return false;

    return int.tryParse(value) != null;
  }
}
