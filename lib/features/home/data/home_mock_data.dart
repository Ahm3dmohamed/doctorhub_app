import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:doctorhub_app/features/home/data/models/speciality_model.dart';
import 'package:flutter/material.dart';

abstract class HomeMockData {
  static const List<SpecialityModel> specialities = [
    SpecialityModel(
      title: 'General',
      icon: Icons.medical_services_outlined,
      iconColor: Color(0xFF247CFF),
      bgColor: Color(0xFFF4F8FF),
    ),
    SpecialityModel(
      title: 'ENT',
      icon: Icons.hearing_outlined,
      iconColor: Color(0xFFFF69B4),
      bgColor: Color(0xFFFFF0F6),
    ),
    SpecialityModel(
      title: 'Pediatric',
      icon: Icons.child_care_outlined,
      iconColor: Color(0xFFFF7A00),
      bgColor: Color(0xFFFFF5EC),
    ),
    SpecialityModel(
      title: 'Urologist',
      icon: Icons.vaccines_outlined,
      iconColor: Color(0xFF247CFF),
      bgColor: Color(0xFFF4F8FF),
    ),
    SpecialityModel(
      title: 'Dentistry',
      icon: Icons.local_hospital_outlined,
      iconColor: Color(0xFFFF69B4),
      bgColor: Color(0xFFFFF0F6),
    ),
    SpecialityModel(
      title: 'Intestine',
      icon: Icons.monitor_heart_outlined,
      iconColor: Color(0xFFFF4D4F),
      bgColor: Color(0xFFFFF2F2),
    ),
    SpecialityModel(
      title: 'Histologist',
      icon: Icons.science_outlined,
      iconColor: Color(0xFF247CFF),
      bgColor: Color(0xFFF4F8FF),
    ),
    SpecialityModel(
      title: 'Hepatology',
      icon: Icons.favorite_border_outlined,
      iconColor: Color(0xFFFF7A00),
      bgColor: Color(0xFFFFF5EC),
    ),
    SpecialityModel(
      title: 'Cardiologist',
      icon: Icons.favorite_outlined,
      iconColor: Color(0xFFFF4D4F),
      bgColor: Color(0xFFFFF2F2),
    ),
    SpecialityModel(
      title: 'Neurologic',
      icon: Icons.psychology_outlined,
      iconColor: Color(0xFF722ED1),
      bgColor: Color(0xFFF9F0FF),
    ),
    SpecialityModel(
      title: 'Pulmonary',
      icon: Icons.air_outlined,
      iconColor: Color(0xFF247CFF),
      bgColor: Color(0xFFF4F8FF),
    ),
    SpecialityModel(
      title: 'Optometry',
      icon: Icons.remove_red_eye_outlined,
      iconColor: Color(0xFFFF69B4),
      bgColor: Color(0xFFFFF0F6),
    ),
  ];

  static const List<DoctorModel> doctors = [
    DoctorModel(
      name: 'Dr. Randy Wigham',
      speciality: 'General',
      hospital: 'RSUD Gatot Subroto',
      rating: 4.8,
      reviewsCount: 4279,
      imagePath: PngImages.doctorImg,
    ),
    DoctorModel(
      name: 'Dr. Jack Sulhan',
      speciality: 'General',
      hospital: 'RSUD Gatot Subroto',
      rating: 4.6,
      reviewsCount: 1279,
      imagePath: PngImages.doctorImage,
    ),
    DoctorModel(
      name: 'Dr. Randy Wigham',
      speciality: 'General',
      hospital: 'RSUD Gatot Subroto',
      rating: 4.5,
      reviewsCount: 1279,
      imagePath: PngImages.doctorImg,
    ),
    DoctorModel(
      name: 'Dr. Randy Wigham',
      speciality: 'Neurologic',
      hospital: 'RSUD Gatot Subroto',
      rating: 4.5,
      reviewsCount: 1279,
      imagePath: PngImages.doctorImage,
    ),
    DoctorModel(
      name: 'Dr. Hathish Sullivan',
      speciality: 'Pediatric',
      hospital: 'RSUD Cipto Mangunkusumo',
      rating: 4.9,
      reviewsCount: 3820,
      imagePath: PngImages.doctorImg,
    ),
    DoctorModel(
      name: 'Dr. Emily Johnson',
      speciality: 'Dentistry',
      hospital: 'RSUD Fatmawati',
      rating: 4.7,
      reviewsCount: 2100,
      imagePath: PngImages.doctorImage,
    ),
  ];
}
