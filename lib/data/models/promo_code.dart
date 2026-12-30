class PromoCode {
  const PromoCode({
    required this.code,
    required this.discountPercent,
    required this.maxDiscount,
    required this.minSpend,
    required this.description,
  });

  final String code;
  final int discountPercent;
  final double maxDiscount;
  final double minSpend;
  final String description;

  double computeDiscount(double subtotal) {
    if (subtotal < minSpend) return 0;
    final raw = subtotal * (discountPercent / 100.0);
    return raw > maxDiscount ? maxDiscount : raw;
  }

  static const List<PromoCode> sandboxPromos = [
    PromoCode(
      code: 'HIMALAYA20',
      discountPercent: 20,
      maxDiscount: 2000,
      minSpend: 2500,
      description: '20% off orders above Rs. 2,500 (max Rs. 2,000)',
    ),
    PromoCode(
      code: 'NEPAL50',
      discountPercent: 50,
      maxDiscount: 3000,
      minSpend: 1000,
      description: 'QA Testing 50% off sandbox orders (max Rs. 3,000)',
    ),
    PromoCode(
      code: 'DASHAIN15',
      discountPercent: 15,
      maxDiscount: 1500,
      minSpend: 1500,
      description: '15% off Festive Nepal collection',
    ),
  ];
}
