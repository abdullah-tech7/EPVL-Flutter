import '../permission/permission_result.dart';
import '../permission/permission_service.dart';
import '../permission/permission_type.dart';

import 'notification_adapter.dart';
import 'notification_request.dart';

final class NotificationService {
  final NotificationAdapter _adapter;
  final PermissionService _permission;

  const NotificationService(this._adapter, this._permission);

  Future<void> initialize() {
    return _adapter.initialize();
  }

  Future<PermissionResult> show(NotificationRequest request) async {
    final permission = await _permission.ensure(PermissionType.notification);

    if (!permission.granted) {
      return permission;
    }

    await _adapter.show(request);

    return permission;
  }

  Future<PermissionResult> schedule(NotificationRequest request) async {
    final permission = await _permission.ensure(PermissionType.notification);

    if (!permission.granted) {
      return permission;
    }

    await _adapter.schedule(request);

    return permission;
  }

  Future<void> cancel(int id) {
    return _adapter.cancel(id);
  }

  Future<void> cancelAll() {
    return _adapter.cancelAll();
  }
}
