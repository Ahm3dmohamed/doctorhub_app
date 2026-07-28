import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/face_id_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/fill_profile_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/login_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/otp_verification_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/register_page.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/pages/book_appointment_page.dart';
import 'package:doctorhub_app/features/home/presentation/pages/home_page.dart';
import 'package:doctorhub_app/features/inbox/presentation/pages/inbox_page.dart';
import 'package:doctorhub_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/profile_page.dart';
import 'package:flutter/material.dart';

import 'package:doctorhub_app/features/search/presentation/pages/search.dart';
import 'package:doctorhub_app/features/home/presentation/pages/recommendation_doctor_page.dart';
import 'package:doctorhub_app/features/home/presentation/pages/doctor_speciality_page.dart';
import 'package:doctorhub_app/features/notification/presentation/pages/notification_page.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/pages/doctor_details_page.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/pages/booking_details_page.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/pages/my_appointment_page.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/pages/reschedule_page.dart';
import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';

import 'package:doctorhub_app/features/profile/presenation/pages/faq_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/medical_record_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/notification_settings_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/payment_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/personal_information_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/security_settings_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/settings_page.dart';

import 'package:doctorhub_app/features/inbox/presentation/pages/create_message_page.dart';
import 'package:doctorhub_app/features/inbox/presentation/pages/chat_page.dart';
import 'package:doctorhub_app/features/inbox/presentation/pages/media_gallery_page.dart';
import 'package:doctorhub_app/features/inbox/presentation/pages/camera_page.dart';
import 'package:doctorhub_app/features/inbox/presentation/pages/video_call_page.dart';

class AppRouters {
  // late final Object? arguments;
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());

      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      case Routes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());

      case Routes.fillProfile:
        return MaterialPageRoute(builder: (_) => const FillProfilePage());

      case Routes.otpVerification:
        return MaterialPageRoute(builder: (_) => const OtpVerificationPage());

      case Routes.faceId:
        return MaterialPageRoute(builder: (_) => const FaceIdPage());

      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case Routes.profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case Routes.inbox:
        return MaterialPageRoute(builder: (_) => const InboxPage());
      case Routes.createMessage:
        return MaterialPageRoute(builder: (_) => const CreateMessagePage());
      case Routes.chat:
        return MaterialPageRoute(
          builder: (_) => const ChatPage(),
          settings: settings,
        );
      case Routes.mediaGallery:
        return MaterialPageRoute(builder: (_) => const MediaGalleryPage());
      case Routes.camera:
        return MaterialPageRoute(builder: (_) => const CameraPage());
      case Routes.videoCall:
        return MaterialPageRoute(
          builder: (_) => const VideoCallPage(),
          settings: settings,
        );
      case Routes.bookAppointment:
        final doctor = settings.arguments as DoctorModel?;
        return MaterialPageRoute(
          builder: (_) => BookAppointmentPage(doctor: doctor),
        );
      case Routes.search:
        return MaterialPageRoute(builder: (_) => const SearchPage());

      case Routes.notification:
        return MaterialPageRoute(builder: (_) => const NotificationPage());

      case Routes.recommendationDoctor:
        return MaterialPageRoute(
            builder: (_) => const RecommendationDoctorPage());

      case Routes.doctorSpeciality:
        return MaterialPageRoute(builder: (_) => const DoctorSpecialityPage());

      case Routes.doctorDetails:
        final doctor = settings.arguments as DoctorModel?;
        return MaterialPageRoute(
          builder: (_) => DoctorDetailsPage(doctor: doctor),
        );

      case Routes.bookingDetails:
        final booking = settings.arguments as BookingAppointmentModel?;
        return MaterialPageRoute(
          builder: (_) => BookingDetailsPage(booking: booking),
        );

      case Routes.myAppointments:
        return MaterialPageRoute(
          builder: (_) => const MyAppointmentPage(),
        );

      case Routes.rescheduleAppointment:
        final appointment = settings.arguments as MyAppointmentModel?;
        return MaterialPageRoute(
          builder: (_) => ReschedulePage(appointment: appointment),
        );

      case Routes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());

      case Routes.personalInformation:
        return MaterialPageRoute(
            builder: (_) => const PersonalInformationPage());

      case Routes.medicalRecord:
        return MaterialPageRoute(builder: (_) => const MedicalRecordPage());

      case Routes.payment:
        return MaterialPageRoute(builder: (_) => const PaymentPage());

      case Routes.notificationSettings:
        return MaterialPageRoute(
            builder: (_) => const NotificationSettingsPage());

      case Routes.faq:
        return MaterialPageRoute(builder: (_) => const FaqPage());

      case Routes.securitySettings:
        return MaterialPageRoute(
            builder: (_) => const SecuritySettingsPage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Placeholder(), // Replace with your default screen
        );
    }
  }
}
