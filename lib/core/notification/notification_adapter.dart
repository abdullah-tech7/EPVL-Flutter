import 'notification_request.dart';

abstract interface class NotificationAdapter {
  Future<void> initialize();

  Future<void> show(NotificationRequest request);

  Future<void> schedule(NotificationRequest request);

  Future<void> cancel(int id);

  Future<void> cancelAll();
}
