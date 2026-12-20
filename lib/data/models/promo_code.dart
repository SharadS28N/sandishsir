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
      code: 'MAISON20',
      discountPercent: 20,
      maxDiscount: 600,
      minSpend: 500,
      description: '20% off Atelier orders above \$500 (max \$600)',
    ),
    PromoCode(
      code: 'TEST50',
      discountPercent: 50,
      maxDiscount: 1500,
      minSpend: 100,
      description: 'QA Testing 50% off sandbox orders (max \$1,500)',
    ),
    PromoCode(
      code: 'VIP15',
      discountPercent: 15,
      maxDiscount: 400,
      minSpend: 250,
      description: '15% off Private Client preview',
    ),
  ];
}
