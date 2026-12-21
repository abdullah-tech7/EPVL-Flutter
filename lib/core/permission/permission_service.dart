import 'permission_adapter.dart';
import 'permission_result.dart';
import 'permission_state.dart';
import 'permission_type.dart';

class PermissionService {
  final PermissionAdapter _adapter;

  const PermissionService(this._adapter);

  Future<PermissionResult> request(PermissionType permission) {
    return _adapter.request(permission);
  }

  Future<PermissionResult> status(PermissionType permission) {
    return _adapter.status(permission);
  }

  Future<PermissionResult> ensure(PermissionType permission) async {
    final current = await status(permission);

    if (current.granted || current.state != PermissionState.denied) {
      return current;
    }

    return request(permission);
  }

  Future<bool> isGranted(PermissionType permission) async {
    return (await status(permission)).granted;
  }

  Future<void> openSettings() {
    return _adapter.openSettings();
  }
}
