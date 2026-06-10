import 'package:intl/intl.dart';

class CurrencyUtils {
  const CurrencyUtils._();

  static String format(double amount, {String symbol = '₹', int decimalDigits = 2}) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: symbol,
      decimalDigits: decimalDigits,
    );
    return formatter.format(amount);
  }

  static String formatCompact(double amount) {
    if (amount >= 10000000) {
      return '${(amount / 10000000).toStringAsFixed(1)} Cr';
    } else if (amount >= 100000) {
      return '${(amount / 100000).toStringAsFixed(1)} L';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)} K';
    }
    return format(amount);
  }

  static String formatWithCommas(double amount) {
    final formatter = NumberFormat('#,##,###.##', 'en_IN');
    return formatter.format(amount);
  }

  static double parse(String value) {
    // Remove currency symbol and commas
    final cleaned = value.replaceAll(RegExp(r'[^\d.-]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  static String toWords(double amount) {
    // Simple implementation for Indian numbering system
    if (amount == 0) return 'Zero';

    final rupees = amount.toInt();
    final paise = ((amount - rupees) * 100).round();

    String result = '';

    if (rupees >= 10000000) {
      final crores = rupees ~/ 10000000;
      result += '_crore(crores, '') ';
      rupees %= 10000000;
    }

    if (rupees >= 100000) {
      final lakhs = rupees ~/ 100000;
      result += '_numberToWords(lakhs) Lakh ';
      rupees %= 100000;
    }

    if (rupees >= 1000) {
      final thousands = rupees ~/ 1000;
      result += '_numberToWords(thousands) Thousand ';
      rupees %= 1000;
    }

    if (rupees > 0) {
      result += '_numberToWords(rupees) ';
    }

    result += 'Rupees';

    if (paise > 0) {
      result += ' and ${_numberToWords(paise)} Paise Only';
    } else {
      result += ' Only';
    }

    return result.trim();
  }

  static String _numberToWords(int num) {
    final ones = ['', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine'];
    final teens = ['Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen'];
    final tens = ['', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'];

    if (num < 10) return ones[num];
    if (num < 20) return teens[num - 10];
    if (num < 100) return '${tens[num ~/ 10]} ${ones[num % 10]}'.trim();
    if (num < 1000) {
      final hundreds = num ~/ 100;
      final remainder = num % 100;
      return '${ones[hundreds]} Hundred ${remainder > 0 ? _numberToWords(remainder) : ''}'.trim();
    }

    return num.toString();
  }
}
