import 'package:material_ui/material_ui.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AppToast {
  static void show(String message, BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: colors.inverseSurface,
      textColor: colors.onInverseSurface,
      gravity: ToastGravity.CENTER,
    );
  }
}
