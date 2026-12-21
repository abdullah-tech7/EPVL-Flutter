import 'notification_payload.dart';
import 'notification_schedule.dart';

class NotificationRequest {
  final int id;

  final String title;

  final String body;

  final NotificationSchedule? schedule;

  final NotificationPayload payload;

  final bool useSystemSound;

  const NotificationRequest({
    required this.id,
    required this.title,
    required this.body,
    this.payload = const NotificationPayload(),
    this.schedule,
    this.useSystemSound = true,
  });

  bool get isScheduled => schedule != null;
}
