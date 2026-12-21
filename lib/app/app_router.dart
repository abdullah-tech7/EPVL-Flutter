import 'package:material_ui/material_ui.dart';

abstract class AppEntry {
  Widget build();
}

enum NavigationType { push, replace, clearStack, pushForResult }

abstract final class AppRoute {
  AppRoute._();

  static final navigatorKey = GlobalKey<NavigatorState>();
  static NavigatorState get _nav => navigatorKey.currentState!;

  static Future<T?> go<T>(
    AppEntry entry, {
    NavigationType type = NavigationType.push,
    Object? arguments,
    VoidCallback? onPop,
  }) {
    final route = MaterialPageRoute<T>(
      settings: RouteSettings(arguments: arguments),
      builder: (_) => entry.build(),
    );

    Future<T?> f;

    switch (type) {
      case NavigationType.push:
        f = _nav.push(route);
        break;

      case NavigationType.replace:
        f = _nav.pushReplacement(route);
        break;

      case NavigationType.clearStack:
        f = _nav.pushAndRemoveUntil(route, (r) => false);
        break;

      case NavigationType.pushForResult:
        f = _nav.push(route);
        break;
    }

    if (onPop != null) {
      f.whenComplete(onPop);
    }

    return f;
  }
}
