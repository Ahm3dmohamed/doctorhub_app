import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';

abstract class ProfileMockData {
  static const UserProfileModel defaultUser = UserProfileModel(
    name: 'Ahmed Hamada',
    email: 'ahmedhamada23@gmail.com',
    avatarPath: PngImages.doctorImg,
    phone: '+201032695113',
  );

  static const List<MedicalRecordModel> thisMonthRecords = [
    MedicalRecordModel(
      date: 'Feb 25',
      title: 'End of observation',
      details: [],
    ),
    MedicalRecordModel(
      date: 'Feb 25',
      title: 'Blood Analysis',
      details: [
        'red blood cell : 4.10 million cells/mcL',
        'hemoglobin : 142 grams/L',
        'hematocrit : 33.6%',
        'white blood cells : 3.850 cells/mcL',
      ],
    ),
    MedicalRecordModel(
      date: 'Feb 25',
      title: 'Blood Analysis',
      details: [
        'red blood cell : 3.90 million cells/mcL',
        'hemoglobin : 122 grams/L',
        'hematocrit : 47.7%',
        'white blood cells : 4.300 cells/mcL',
      ],
    ),
  ];

  static const List<MedicalRecordModel> januaryRecords = [
    MedicalRecordModel(
      date: 'Feb 25',
      title: 'End of observation',
      details: [],
    ),
    MedicalRecordModel(
      date: 'Feb 25',
      title: 'Blood Analysis',
      details: [
        'red blood cell : 4.30 million cells/mcL',
        'hemoglobin : 132 grams/L',
        'hematocrit : 37.7%',
        'white blood cells : 4.700 cells/mcL',
      ],
    ),
    MedicalRecordModel(
      date: 'Feb 25',
      title: 'Blood Analysis',
      details: [
        'red blood cell : 3.90 million cells/mcL',
        'hemoglobin : 118 grams/L',
        'hematocrit : 38.7%',
        'white blood cells : 4.500 cells/mcL',
      ],
    ),
  ];

  static const List<PaymentMethodModel> paymentMethods = [
    PaymentMethodModel(
      name: 'Paypal',
      maskedAccount: '•••• •••• •••• 37842',
      iconPath: SvgImages.google, // SVG placeholder / icon mapping
    ),
    PaymentMethodModel(
      name: 'Master Card',
      maskedAccount: '•••• •••• •••• 42492',
      iconPath: SvgImages.apple,
    ),
    PaymentMethodModel(
      name: 'Apple Pay',
      maskedAccount: '•••• •••• •••• 27476',
      iconPath: SvgImages.apple,
    ),
    PaymentMethodModel(
      name: 'Payoneer',
      maskedAccount: '•••• •••• •••• 57643',
      iconPath: SvgImages.facebook,
    ),
    PaymentMethodModel(
      name: 'Dana',
      maskedAccount: '•••• •••• •••• 10094',
      iconPath: SvgImages.docLogo,
    ),
  ];

  static const List<FaqModel> faqs = [
    FaqModel(
      question: "What should I expect during a doctor's appointment?",
      answer:
          "During a doctor's appointment, you can expect to discuss your medical history, current symptoms or concerns, and any medications or treatments you are taking. The doctor will likely perform a physical exam and may order additional tests or procedures if necessary.",
    ),
    FaqModel(
      question: "What should I bring to my doctor's appointment?",
      answer:
          "Bring your photo ID, insurance card, list of current medications, and any relevant previous medical records or test results.",
    ),
    FaqModel(
      question: "What if I need to cancel or reschedule my appointment?",
      answer:
          "Please notify us at least 24 hours in advance to reschedule or cancel your appointment without any cancellation fee.",
    ),
    FaqModel(
      question: "How do I make an appointment with a doctor?",
      answer:
          "You can easily book an appointment through our app by selecting a doctor, date, and available time slot.",
    ),
    FaqModel(
      question: "How early should I arrive for my doctor's appointment?",
      answer:
          "We recommend arriving 15 minutes before your scheduled appointment time to complete any necessary check-in procedures.",
    ),
    FaqModel(
      question: "How long will my doctor's appointment take?",
      answer:
          "Standard consultations usually take 20 to 30 minutes, while comprehensive health check-ups may take up to an hour.",
    ),
    FaqModel(
      question: "How much will my doctor's appointment cost?",
      answer:
          "The cost depends on your insurance coverage and the specific services required. Estimated costs are displayed prior to booking.",
    ),
    FaqModel(
      question: "What should I look for in a good doctor?",
      answer:
          "Look for board certification, relevant experience in your condition, positive patient reviews, and good communication skills.",
    ),
  ];
}
