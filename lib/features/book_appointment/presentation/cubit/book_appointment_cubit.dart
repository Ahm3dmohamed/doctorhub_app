import 'package:doctorhub_app/features/book_appointment/data/book_appointment_mock_data.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/payment_method_model.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_state.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookAppointmentCubit extends Cubit<BookAppointmentState> {
  BookAppointmentCubit({DoctorModel? doctor})
    : super(
        BookAppointmentState(
          currentStep: 0,
          booking: BookAppointmentMockData.getDefaultBooking(doctor),
          selectedDateNum: '08',
          selectedTimeSlot: '08.30 AM',
          selectedPaymentCategory: PaymentCategory.creditCard,
        ),
      );

  void goToStep(int step) {
    if (step >= 0 && step <= 2) {
      emit(state.copyWith(currentStep: step));
    }
  }

  void selectDate(String day, String dateNum) {
    final formattedDate = '$day, $dateNum May 2023';
    emit(
      state.copyWith(
        selectedDateNum: dateNum,
        booking: state.booking.copyWith(selectedDate: formattedDate),
      ),
    );
  }

  void selectTimeSlot(String time) {
    emit(
      state.copyWith(
        selectedTimeSlot: time,
        booking: state.booking.copyWith(selectedTime: time),
      ),
    );
  }

  void selectAppointmentType(AppointmentType type) {
    emit(
      state.copyWith(booking: state.booking.copyWith(appointmentType: type)),
    );
  }

  void selectPaymentCategory(PaymentCategory category) {
    emit(state.copyWith(selectedPaymentCategory: category));
  }

  void selectPaymentMethod(PaymentMethodModel method) {
    emit(
      state.copyWith(
        selectedPaymentCategory: method.category,
        booking: state.booking.copyWith(paymentMethod: method),
      ),
    );
  }
}
