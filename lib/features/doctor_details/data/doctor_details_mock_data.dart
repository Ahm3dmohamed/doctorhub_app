import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/doctor_details/data/models/doctor_details_model.dart';
import 'package:doctorhub_app/features/doctor_details/data/models/doctor_review_model.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';

abstract class DoctorDetailsMockData {
  static DoctorDetailsModel getDoctorDetails(DoctorModel? baseDoctor) {
    final doctor =
        baseDoctor ??
        const DoctorModel(
          name: 'Dr. Randy Wigham',
          speciality: 'General',
          hospital: 'RSUD Gatot Subroto',
          rating: 4.8,
          reviewsCount: 4279,
          imagePath: PngImages.doctorImg,
        );

    return DoctorDetailsModel(
      doctor: doctor,
      aboutMe:
          'Dr. Jenny Watson is the top most Immunologists specialist in Christ Hospital at London. She achived several awards for her wonderful contribution in medical field. She is available for private consultation.',
      workingTime: 'Monday - Friday, 08.00 AM - 20.00 PM',
      strNumber: '4726482464',
      practicePlaceName: 'Practice Place',
      practicePlaceAddress: 'Cairo, Egypt',
      practiceExperienceHospital: 'RSPAD Gatot Soebroto',
      practiceExperienceYears: '2017 - sekarang',
      reviews: const [
        DoctorReviewModel(
          reviewerName: 'Jane Cooper',
          reviewerAvatar: PngImages.doctorImage,
          rating: 5.0,
          date: 'Today',
          reviewText:
              'As someone who lives in a remote area with limited access to healthcare, this telemedicine app has been a game changer for me. I can easily schedule virtual appointments with doctors and get the care I need without having to travel long distances.',
        ),
        DoctorReviewModel(
          reviewerName: 'Robert Fox',
          reviewerAvatar: PngImages.doctorImg,
          rating: 5.0,
          date: 'Today',
          reviewText:
              'I was initially skeptical about using a telemedicine app but this app has exceeded my expectations. The doctors are highly qualified and provide excellent care.',
        ),
        DoctorReviewModel(
          reviewerName: 'Jacob Jones',
          reviewerAvatar: PngImages.doctorImage,
          rating: 5.0,
          date: 'Today',
          reviewText:
              'Very professional and friendly doctor. Explained everything clearly and provided great medical advice.',
        ),
      ],
    );
  }
}
