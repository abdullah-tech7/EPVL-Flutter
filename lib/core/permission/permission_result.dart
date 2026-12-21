import 'permission_state.dart';

class PermissionResult {
  final PermissionState state;

  final bool openSettings;

  const PermissionResult({required this.state, this.openSettings = false});

  /// Limited photo access and provisional notifications are usable grants.
  bool get granted => switch (state) {
    PermissionState.granted ||
    PermissionState.limited ||
    PermissionState.provisional => true,
    _ => false,
  };
}
