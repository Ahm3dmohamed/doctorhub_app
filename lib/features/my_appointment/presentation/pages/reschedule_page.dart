import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/appointment_schedule_picker.dart';
import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Screen for rescheduling an existing upcoming appointment.
///
/// Receives a [MyAppointmentModel] via route arguments and manages
/// selection state locally — no Cubit needed for a one-shot operation.
class ReschedulePage extends StatefulWidget {
  const ReschedulePage({super.key, this.appointment});

  final MyAppointmentModel? appointment;

  @override
  State<ReschedulePage> createState() => _ReschedulePageState();
}

class _ReschedulePageState extends State<ReschedulePage> {
  String _selectedDateNum = '08';
  String _selectedTime = '08.30 AM';
  AppointmentType _selectedType = AppointmentType.inPerson;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: AppBackButton(),
        ),
        title: Text(
          'Reschedule',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        physics: const BouncingScrollPhysics(),
        child: AppointmentSchedulePicker(
          selectedDateNum: _selectedDateNum,
          selectedTimeSlot: _selectedTime,
          selectedAppointmentType: _selectedType,
          onDateSelected: (_, dateNum) =>
              setState(() => _selectedDateNum = dateNum),
          onTimeSelected: (slot) => setState(() => _selectedTime = slot),
          onAppointmentTypeSelected: (type) =>
              setState(() => _selectedType = type),
        ),
      ),
      bottomNavigationBar: _BottomBar(onReschedule: _onConfirm),
    );
  }

  void _onConfirm() {
    Navigator.of(context).pushNamed(Routes.bookingDetails);
  }
}

// ── Bottom action bar ─────────────────────────────────────────────────────────

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.onReschedule});

  final VoidCallback onReschedule;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: AppPrimaryButton(label: 'Reschedule', onPressed: onReschedule),
      ),
    );
  }
}
