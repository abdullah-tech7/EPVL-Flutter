import 'package:permission_handler/permission_handler.dart';

import 'permission_adapter.dart';
import 'permission_result.dart';
import 'permission_state.dart';
import 'permission_type.dart';

class PermissionHandlerAdapter implements PermissionAdapter {
  @override
  Future<PermissionResult> request(PermissionType permission) async {
    final status = await _permission(permission).request();

    return _result(status);
  }

  @override
  Future<PermissionResult> status(PermissionType permission) async {
    final status = await _permission(permission).status;

    return _result(status);
  }

  @override
  Future<void> openSettings() async {
    await openAppSettings();
  }

  Permission _permission(PermissionType permission) {
    switch (permission) {
      case PermissionType.notification:
        return Permission.notification;

      case PermissionType.camera:
        return Permission.camera;

      case PermissionType.microphone:
        return Permission.microphone;

      case PermissionType.location:
        return Permission.location;

      case PermissionType.locationAlways:
        return Permission.locationAlways;

      case PermissionType.photos:
        return Permission.photos;

      case PermissionType.storage:
        return Permission.storage;

      case PermissionType.calendar:
        return Permission.calendar;

      case PermissionType.contacts:
        return Permission.contacts;

      case PermissionType.bluetooth:
        return Permission.bluetooth;
    }
  }

  PermissionResult _result(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return const PermissionResult(state: PermissionState.granted);

      case PermissionStatus.permanentlyDenied:
        return const PermissionResult(
          state: PermissionState.permanentlyDenied,
          openSettings: true,
        );

      case PermissionStatus.denied:
        return const PermissionResult(state: PermissionState.denied);

      case PermissionStatus.restricted:
        return const PermissionResult(state: PermissionState.restricted);

      case PermissionStatus.limited:
        return const PermissionResult(state: PermissionState.limited);

      case PermissionStatus.provisional:
        return const PermissionResult(state: PermissionState.provisional);
    }
  }
}
