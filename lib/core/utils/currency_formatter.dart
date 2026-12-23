import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  /// Formats amount in Nepalese Rupees (NPR)
  static final NumberFormat _npr = NumberFormat.currency(
    locale: 'ne_NP',
    symbol: 'Rs.',
    decimalDigits: 0,
  );

  /// Formats amount in Nepalese Rupees (NPR)
  static String formatNpr(double amount) => _npr.format(amount);

  /// Formats amount in US Dollars (USD) - maintained for backwards compatibility
  static final NumberFormat _usd = NumberFormat.currency(
    locale: 'en_US',
    symbol: '\$',
    decimalDigits: 0,
  );

  /// Formats amount in US Dollars (USD)
  static String formatUsd(double amount) => _usd.format(amount);

  /// Returns the appropriate formatter based on currency type
  static String format(double amount, {String currency = 'NPR'}) {
    if (currency == 'USD' || currency == 'US') {
      return _usd.format(amount);
    }
    return _npr.format(amount);
  }

  static int discountPercent(double price, double mrp) {
    if (mrp <= price || mrp <= 0) return 0;
    return (((mrp - price) / mrp) * 100).round();
  }
}