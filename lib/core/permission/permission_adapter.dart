import 'permission_result.dart';
import 'permission_type.dart';

abstract interface class PermissionAdapter {
  Future<PermissionResult> request(PermissionType permission);

  Future<PermissionResult> status(PermissionType permission);

  Future<void> openSettings();
}
