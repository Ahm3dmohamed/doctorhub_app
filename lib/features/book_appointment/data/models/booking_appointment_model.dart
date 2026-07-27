import 'package:doctorhub_app/features/book_appointment/data/models/payment_method_model.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';

enum AppointmentType { inPerson, videoCall, phoneCall }

class BookingAppointmentModel {
  final DoctorModel doctor;
  final String selectedDate;
  final String selectedTime;
  final AppointmentType appointmentType;
  final PaymentMethodModel paymentMethod;
  final double subtotal;
  final double tax;

  const BookingAppointmentModel({
    required this.doctor,
    required this.selectedDate,
    required this.selectedTime,
    required this.appointmentType,
    required this.paymentMethod,
    required this.subtotal,
    required this.tax,
  });

  double get total => subtotal + tax;

  String get appointmentTypeTitle {
    switch (appointmentType) {
      case AppointmentType.inPerson:
        return 'In Person';
      case AppointmentType.videoCall:
        return 'Video Call';
      case AppointmentType.phoneCall:
        return 'Phone Call';
    }
  }

  BookingAppointmentModel copyWith({
    DoctorModel? doctor,
    String? selectedDate,
    String? selectedTime,
    AppointmentType? appointmentType,
    PaymentMethodModel? paymentMethod,
    double? subtotal,
    double? tax,
  }) {
    return BookingAppointmentModel(
      doctor: doctor ?? this.doctor,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      appointmentType: appointmentType ?? this.appointmentType,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      subtotal: subtotal ?? this.subtotal,
      tax: tax ?? this.tax,
    );
  }
}
