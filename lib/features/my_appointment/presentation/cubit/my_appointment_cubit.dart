import 'package:doctorhub_app/features/my_appointment/data/my_appointment_mock_data.dart';
import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/cubit/my_appointment_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit managing tab selection and appointment list mutations
/// (cancel, reschedule) for the My Appointment screen.
class MyAppointmentCubit extends Cubit<MyAppointmentState> {
  MyAppointmentCubit()
    : super(
        const MyAppointmentState(
          selectedTabIndex: 0,
          upcomingList: MyAppointmentMockData.upcoming,
          completedList: MyAppointmentMockData.completed,
          cancelledList: MyAppointmentMockData.cancelled,
        ),
      );

  // ── Tab ─────────────────────────────────────────────────────────────────────

  void selectTab(int index) {
    if (index == state.selectedTabIndex) return;
    emit(state.copyWith(selectedTabIndex: index));
  }

  // ── Upcoming mutations ───────────────────────────────────────────────────────

  /// Moves an upcoming appointment to the cancelled list.
  void cancelAppointment(String id) {
    final appointment = state.upcomingList.firstWhere((a) => a.id == id);
    final updated = appointment.copyWith(status: AppointmentStatus.cancelled);

    emit(
      state.copyWith(
        upcomingList: state.upcomingList.where((a) => a.id != id).toList(),
        cancelledList: [updated, ...state.cancelledList],
      ),
    );
  }

  /// Updates an upcoming appointment's date and time after reschedule.
  void rescheduleAppointment(String id, String newDate, String newTime) {
    final upcomingList = state.upcomingList.map((a) {
      if (a.id != id) return a;
      return a.copyWith(date: newDate, time: newTime);
    }).toList();

    emit(state.copyWith(upcomingList: upcomingList));
  }
}
