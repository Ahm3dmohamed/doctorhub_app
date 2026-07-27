import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';

/// Status of a patient appointment.
enum AppointmentStatus { upcoming, completed, cancelled }

/// Domain model representing a scheduled patient appointment.
///
/// Immutable and serialisation-agnostic.
class MyAppointmentModel {
  const MyAppointmentModel({
    required this.id,
    required this.doctor,
    required this.date,
    required this.time,
    required this.status,
  });

  final String id;
  final DoctorModel doctor;

  /// Human-readable date, e.g. "Wed, 17 May".
  final String date;

  /// Human-readable time, e.g. "08.30 AM".
  final String time;

  final AppointmentStatus status;

  MyAppointmentModel copyWith({
    String? id,
    DoctorModel? doctor,
    String? date,
    String? time,
    AppointmentStatus? status,
  }) {
    return MyAppointmentModel(
      id: id ?? this.id,
      doctor: doctor ?? this.doctor,
      date: date ?? this.date,
      time: time ?? this.time,
      status: status ?? this.status,
    );
  }
}
