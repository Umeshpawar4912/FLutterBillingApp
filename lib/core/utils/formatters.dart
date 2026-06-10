import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }

  static String formatNumber(double number) {
    final formatter = NumberFormat('#,##,###.##', 'en_IN');
    return formatter.format(number);
  }

  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  static String formatPhoneNumber(String phoneNumber) {
    if (phoneNumber.length != 10) return phoneNumber;
    return '${phoneNumber.substring(0, 5)} ${phoneNumber.substring(5)}';
  }

  static String formatGSTNumber(String gstNumber) {
    if (gstNumber.length != 15) return gstNumber;
    return '${gstNumber.substring(0, 2)} ${gstNumber.substring(2, 12)} ${gstNumber.substring(12)}';
  }

  static String abbreviateNumber(double number) {
    if (number >= 10000000) {
      return '${(number / 10000000).toStringAsFixed(1)}Cr';
    } else if (number >= 100000) {
      return '${(number / 100000).toStringAsFixed(1)}L';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toStringAsFixed(0);
  }
}
