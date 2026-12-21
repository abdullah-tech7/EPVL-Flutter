import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/notification/flutter_notification_adapter.dart';
import '../core/notification/notification_service.dart';

import '../core/permission/permission_handler_adapter.dart';
import '../core/permission/permission_service.dart';

import '../core/system/lang.dart';
import '../core/system/pref.dart';

import '../database/sqlite/database_service.dart';

class AppConfig {
  static late Pref pref;
  static late AppLang lang;
  static late SqliteDatabaseService sqliteDB;

  static late PermissionService permission;
  static late NotificationService notification;

  static Future<void> init() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    pref = Pref(sharedPreferences);

    lang = AppLang(
      pref,
      supportedLocales: const ['ar', 'en'],
      fallbackLocale: 'ar',
    );

    sqliteDB = SqliteDatabaseService();
    await sqliteDB.init();

    permission = PermissionService(PermissionHandlerAdapter());

    notification = NotificationService(
      FlutterNotificationAdapter(FlutterLocalNotificationsPlugin()),
      permission,
    );

    await notification.initialize();
  }
}
