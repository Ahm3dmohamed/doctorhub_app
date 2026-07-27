import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/payment_method_model.dart';

class BookAppointmentState {
  final int currentStep; // 0: Date & Time, 1: Payment, 2: Summary
  final BookingAppointmentModel booking;
  final String selectedDateNum;
  final String selectedTimeSlot;
  final PaymentCategory selectedPaymentCategory;

  const BookAppointmentState({
    required this.currentStep,
    required this.booking,
    required this.selectedDateNum,
    required this.selectedTimeSlot,
    required this.selectedPaymentCategory,
  });

  BookAppointmentState copyWith({
    int? currentStep,
    BookingAppointmentModel? booking,
    String? selectedDateNum,
    String? selectedTimeSlot,
    PaymentCategory? selectedPaymentCategory,
  }) {
    return BookAppointmentState(
      currentStep: currentStep ?? this.currentStep,
      booking: booking ?? this.booking,
      selectedDateNum: selectedDateNum ?? this.selectedDateNum,
      selectedTimeSlot: selectedTimeSlot ?? this.selectedTimeSlot,
      selectedPaymentCategory:
          selectedPaymentCategory ?? this.selectedPaymentCategory,
    );
  }
}
