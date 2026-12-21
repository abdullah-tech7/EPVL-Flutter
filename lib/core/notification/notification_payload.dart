class NotificationPayload {
  /// Optional app-defined value used to route or interpret a notification.
  final String? category;

  final Map<String, dynamic> data;

  const NotificationPayload({this.category, this.data = const {}});

  Map<String, dynamic> toJson() {
    return {if (category != null) 'category': category, 'data': data};
  }

  factory NotificationPayload.fromJson(Map<String, dynamic> json) {
    return NotificationPayload(
      category: json['category'] as String?,
      data: Map<String, dynamic>.from(json['data'] as Map? ?? const {}),
    );
  }
}
