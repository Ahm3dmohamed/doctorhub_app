enum PaymentCategory { creditCard, bankTransfer, paypal }

class PaymentMethodModel {
  final String id;
  final String title;
  final String? subtitle;
  final PaymentCategory category;

  const PaymentMethodModel({
    required this.id,
    required this.title,
    this.subtitle,
    required this.category,
  });
}
