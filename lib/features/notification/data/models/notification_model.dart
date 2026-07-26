import 'package:flutter/cupertino.dart';

enum NotificationType { appointment, schedule, video, cancelled, payment }

class NotificationModel {
  final NotificationType type;
  final String title;
  final String body;
  bool isRead;

  NotificationModel({
    required this.type,
    required this.title,
    required this.body,
    this.isRead = false,
  });

  Color get iconBg {
    switch (type) {
      case NotificationType.cancelled:
        return const Color(0xFFFFEEEE);
      default:
        return const Color(0xFFE8F3FF);
    }
  }

  IconData get icon {
    switch (type) {
      case NotificationType.appointment:
        return CupertinoIcons.checkmark_circle_fill;
      case NotificationType.schedule:
        return CupertinoIcons.calendar;
      case NotificationType.video:
        return CupertinoIcons.video_camera_solid;
      case NotificationType.cancelled:
        return CupertinoIcons.xmark_circle_fill;
      case NotificationType.payment:
        return CupertinoIcons.creditcard_fill;
    }
  }

  Color get iconColor {
    switch (type) {
      case NotificationType.cancelled:
        return const Color(0xFFFF4D4F);
      default:
        return const Color(0xFF247CFF);
    }
  }
}
