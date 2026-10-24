import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/payment_method_model.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';

abstract class BookAppointmentMockData {
  static const List<Map<String, String>> dates = [
    {'day': 'Mon', 'date': '06'},
    {'day': 'Tue', 'date': '07'},
    {'day': 'Wed', 'date': '08'},
    {'day': 'Thu', 'date': '09'},
    {'day': 'Fri', 'date': '10'},
    {'day': 'Sat', 'date': '11'},
  ];

  static const List<String> timeSlots = [
    '08.00 AM',
    '08.30 AM',
    '09.00 AM',
    '09.30 AM',
    '10.00 AM',
    '11.00 AM',
  ];

  static const List<PaymentMethodModel> creditCardOptions = [
    PaymentMethodModel(
      id: 'mastercard',
      title: 'Master Card',
      category: PaymentCategory.creditCard,
    ),
    PaymentMethodModel(
      id: 'amex',
      title: 'American Express',
      category: PaymentCategory.creditCard,
    ),
    PaymentMethodModel(
      id: 'capitalone',
      title: 'Capital One',
      category: PaymentCategory.creditCard,
    ),
    PaymentMethodModel(
      id: 'barclays',
      title: 'Barclays',
      category: PaymentCategory.creditCard,
    ),
  ];

  static const PaymentMethodModel defaultPaypal = PaymentMethodModel(
    id: 'paypal',
    title: 'Paypal',
    subtitle: '•••• •••• •••• 5794',
    category: PaymentCategory.paypal,
  );

  static BookingAppointmentModel getDefaultBooking(DoctorModel? doctor) {
    return BookingAppointmentModel(
      doctor:
          doctor ??
          const DoctorModel(
            name: 'Dr. Randy Wigham',
            speciality: 'General',
            hospital: 'RSUD Gatot Subroto',
            rating: 4.8,
            reviewsCount: 4279,
            imagePath: PngImages.doctorImg,
          ),
      selectedDate: 'Wednesday, 08 May 2023',
      selectedTime: '08.30 AM',
      appointmentType: AppointmentType.inPerson,
      paymentMethod: defaultPaypal,
      subtotal: 4694,
      tax: 250,
    );
  }
}
