import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_cubit.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_state.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/appointment_schedule_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Step 1 of the booking flow — adapts [BookAppointmentCubit] callbacks
/// into [AppointmentSchedulePicker] so no UI logic lives here.
class DateTimeStepContent extends StatelessWidget {
  const DateTimeStepContent({
    super.key,
    required this.state,
    required this.cubit,
  });

  final BookAppointmentState state;
  final BookAppointmentCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      physics: const BouncingScrollPhysics(),
      child: AppointmentSchedulePicker(
        selectedDateNum: state.selectedDateNum,
        selectedTimeSlot: state.selectedTimeSlot,
        selectedAppointmentType: state.booking.appointmentType,
        onDateSelected: cubit.selectDate,
        onTimeSelected: cubit.selectTimeSlot,
        onAppointmentTypeSelected: cubit.selectAppointmentType,
      ),
    );
  }
}
