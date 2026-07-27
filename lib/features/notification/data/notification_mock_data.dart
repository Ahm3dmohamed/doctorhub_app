import 'package:doctorhub_app/features/notification/data/models/notification_model.dart';

abstract class NotificationMockData {
  static List<NotificationModel> get todayNotifications => [
        NotificationModel(
          type: NotificationType.appointment,
          title: 'Appointment Success',
          body:
              "Congratulations - your appointment is confirmed! We're looking forward to working with you and helping you achieve your goals.",
        ),
        NotificationModel(
          type: NotificationType.schedule,
          title: 'Schedule Changed',
          body:
              "We have successfully changed your appointment with Dr. Randy Wigham. Don't forget to update your appointment.",
          isRead: false,
        ),
        NotificationModel(
          type: NotificationType.video,
          title: 'Video Call Appointment',
          body:
              "Well send you a link to join the call at the booking details, so all you need is a computer or mobile device with a camera and an internet connection.",
        ),
      ];

  static List<NotificationModel> get yesterdayNotifications => [
        NotificationModel(
          type: NotificationType.cancelled,
          title: 'Appointment Cancelled',
          body:
              "You have successfully cancelled your appointment with Dr. Randy Wigham. 50% of the funds will be returned to your account.",
          isRead: true,
        ),
        NotificationModel(
          type: NotificationType.payment,
          title: 'New Payment Added!',
          body: 'Your payment has been successfully linked with Doctas.',
          isRead: false,
        ),
      ];
}
