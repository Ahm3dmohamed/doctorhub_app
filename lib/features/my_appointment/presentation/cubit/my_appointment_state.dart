import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';

/// Immutable state for the My Appointment feature.
class MyAppointmentState {
  const MyAppointmentState({
    required this.selectedTabIndex,
    required this.upcomingList,
    required this.completedList,
    required this.cancelledList,
  });

  /// 0 = Upcoming, 1 = Completed, 2 = Cancelled.
  final int selectedTabIndex;
  final List<MyAppointmentModel> upcomingList;
  final List<MyAppointmentModel> completedList;
  final List<MyAppointmentModel> cancelledList;

  MyAppointmentState copyWith({
    int? selectedTabIndex,
    List<MyAppointmentModel>? upcomingList,
    List<MyAppointmentModel>? completedList,
    List<MyAppointmentModel>? cancelledList,
  }) {
    return MyAppointmentState(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      upcomingList: upcomingList ?? this.upcomingList,
      completedList: completedList ?? this.completedList,
      cancelledList: cancelledList ?? this.cancelledList,
    );
  }
}
