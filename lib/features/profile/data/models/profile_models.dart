/// Profile User Model
class UserProfileModel {
  final String name;
  final String email;
  final String avatarPath;
  final String phone;

  const UserProfileModel({
    required this.name,
    required this.email,
    required this.avatarPath,
    required this.phone,
  });
}

/// Medical Record Item Model
class MedicalRecordModel {
  final String date;
  final String title;
  final List<String> details;

  const MedicalRecordModel({
    required this.date,
    required this.title,
    required this.details,
  });
}

/// Payment Method Model
class PaymentMethodModel {
  final String name;
  final String maskedAccount;
  final String iconPath;
  final bool isConnected;

  const PaymentMethodModel({
    required this.name,
    required this.maskedAccount,
    required this.iconPath,
    this.isConnected = true,
  });
}

/// FAQ Item Model
class FaqModel {
  final String question;
  final String answer;

  const FaqModel({
    required this.question,
    required this.answer,
  });
}
