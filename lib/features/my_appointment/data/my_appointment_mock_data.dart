import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';

/// Single source of truth for all mock appointment data.
abstract class MyAppointmentMockData {
  // ── Shared Doctors ──────────────────────────────────────────────────────────
  static const DoctorModel _drRandy = DoctorModel(
    name: 'Dr. Randy Wigham',
    speciality: 'General Medical Checkup',
    hospital: 'RSUD Gatot Subroto',
    rating: 4.8,
    reviewsCount: 4279,
    imagePath: PngImages.doctorImg,
  );

  static const DoctorModel _drJack = DoctorModel(
    name: 'Dr. Jack Sullivan',
    speciality: 'General Medical Checkup',
    hospital: 'RSUD Gatot Subroto',
    rating: 4.8,
    reviewsCount: 4279,
    imagePath: PngImages.doctorImage,
  );

  static const DoctorModel _drgHanna = DoctorModel(
    name: 'Drg. Hanna Stanton',
    speciality: 'General Medical Checkup',
    hospital: 'RSUD Fatmawati',
    rating: 4.8,
    reviewsCount: 4279,
    imagePath: PngImages.doctorImg,
  );

  // ── Upcoming ────────────────────────────────────────────────────────────────
  static const List<MyAppointmentModel> upcoming = [
    MyAppointmentModel(
      id: 'up_001',
      doctor: _drRandy,
      date: 'Wed, 17 May',
      time: '08.30 AM',
      status: AppointmentStatus.upcoming,
    ),
    MyAppointmentModel(
      id: 'up_002',
      doctor: _drJack,
      date: 'Wed, 17 May',
      time: '08.30 AM',
      status: AppointmentStatus.upcoming,
    ),
    MyAppointmentModel(
      id: 'up_003',
      doctor: _drgHanna,
      date: 'Wed, 17 May',
      time: '08.30 AM',
      status: AppointmentStatus.upcoming,
    ),
  ];

  // ── Completed ───────────────────────────────────────────────────────────────
  static const List<MyAppointmentModel> completed = [
    MyAppointmentModel(
      id: 'co_001',
      doctor: _drRandy,
      date: 'Wed, 17 May',
      time: '08.30 AM',
      status: AppointmentStatus.completed,
    ),
    MyAppointmentModel(
      id: 'co_002',
      doctor: _drJack,
      date: 'Wed, 17 May',
      time: '06.30 AM',
      status: AppointmentStatus.completed,
    ),
    MyAppointmentModel(
      id: 'co_003',
      doctor: _drgHanna,
      date: 'Wed, 17 May',
      time: '06.30 AM',
      status: AppointmentStatus.completed,
    ),
  ];

  // ── Cancelled ───────────────────────────────────────────────────────────────
  static const List<MyAppointmentModel> cancelled = [
    MyAppointmentModel(
      id: 'ca_001',
      doctor: _drRandy,
      date: 'Wed, 17 May',
      time: '06.30 AM',
      status: AppointmentStatus.cancelled,
    ),
    MyAppointmentModel(
      id: 'ca_002',
      doctor: _drJack,
      date: 'Wed, 17 May',
      time: '08.30 AM',
      status: AppointmentStatus.cancelled,
    ),
    MyAppointmentModel(
      id: 'ca_003',
      doctor: _drgHanna,
      date: 'Wed, 17 May',
      time: '08.00 AM',
      status: AppointmentStatus.cancelled,
    ),
  ];
}
