import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_cubit.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_state.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/booking_stepper_bar.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/date_time_step_content.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/payment_step_content.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/summary_step_content.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookAppointmentPage extends StatelessWidget {
  final DoctorModel? doctor;

  const BookAppointmentPage({super.key, this.doctor});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BookAppointmentCubit>(
      create: (_) => BookAppointmentCubit(doctor: doctor),
      child: const _BookAppointmentView(),
    );
  }
}

class _BookAppointmentView extends StatelessWidget {
  const _BookAppointmentView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookAppointmentCubit, BookAppointmentState>(
      builder: (context, state) {
        final cubit = context.read<BookAppointmentCubit>();
        final currentStep = state.currentStep;

        return Scaffold(
          backgroundColor: AppColors.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: AppColors.scaffoldBackgroundColor,
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppBackButton(
                onTap: () {
                  if (currentStep > 0) {
                    cubit.goToStep(currentStep - 1);
                  } else {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ),
            title: Text(
              'Book Appointment',
              style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
            ),
            centerTitle: true,
          ),
          body: Column(
            children: [
              BookingStepperBar(currentStep: currentStep),
              Expanded(
                child: IndexedStack(
                  index: currentStep,
                  children: [
                    DateTimeStepContent(state: state, cubit: cubit),
                    PaymentStepContent(state: state, cubit: cubit),
                    SummaryStepContent(state: state, cubit: cubit),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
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
              child: AppPrimaryButton(
                label: currentStep < 2 ? 'Continue' : 'Book Now',
                onPressed: () {
                  if (currentStep < 2) {
                    cubit.goToStep(currentStep + 1);
                  } else {
                    Navigator.of(context).pushNamed(
                      Routes.bookingDetails,
                      arguments: state.booking,
                    );
                  }
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
