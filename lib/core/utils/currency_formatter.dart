import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  /// Formats amount in Nepalese Rupees (NPR) using Latin numerals (e.g. Rs. 3,250)
  static final NumberFormat _npr = NumberFormat('#,##0', 'en_US');
  static final NumberFormat _nprDecimals = NumberFormat('#,##0.00', 'en_US');

  static String formatNpr(double amount) => 'Rs. ${_npr.format(amount)}';

  /// Formats amount in Nepalese Rupees with two decimals (e.g. Rs. 3,250.00)
  static String formatNprWithDecimals(double amount) =>
      'Rs. ${_nprDecimals.format(amount)}';

  /// Splits NPR amount into whole part and fractional part for luxury display.
  static ({String whole, String fraction}) splitNpr(double amount) {
    final formatted = _nprDecimals.format(amount);
    final parts = formatted.split('.');
    return (whole: 'Rs. ${parts[0]}', fraction: '.${parts[1]}');
  }

  /// Formats amount in the specified currency (defaults to NPR).
  static String format(double amount, {String currency = 'NPR'}) {
    return formatNpr(amount);
  }

  static int discountPercent(double price, double mrp) {
    if (mrp <= price || mrp <= 0) return 0;
    return (((mrp - price) / mrp) * 100).round();
  }
}
