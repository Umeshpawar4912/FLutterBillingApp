class AppConstants {
  const AppConstants._();

  static const String appName = 'Business Accounting';
  static const String appVersion = '1.0.0';
  
  // GST Rates
  static const List<String> gstRates = [
    'None',
    '0%',
    '5%',
    '12%',
    '18%',
    '28%',
  ];
  
  // Units
  static const List<String> commonUnits = [
    'PCS',   // Pieces
    'KGS',   // Kilograms
    'GMS',   // Grams
    'LTR',   // Liters
    'ML',    // Milliliters
    'MTR',   // Meters
    'BDL',   // Bundles
    'BOX',   // Boxes
    'DOZ',   // Dozens
    'SET',   // Sets
  ];
  
  // Payment Modes
  static const List<String> paymentModes = [
    'Cash',
    'Bank',
    'UPI',
    'Cheque',
    'Other',
  ];
  
  // Credit Period Options (in days)
  static const List<int> creditPeriodOptions = [
    0,    // No credit
    7,    // 1 week
    15,   // 15 days
    30,   // 1 month
    45,   // 45 days
    60,   // 2 months
    90,   // 3 months
  ];
  
  // Date Format
  static const String dateFormat = 'dd MMM yyyy';
  static const String dateTimeFormat = 'dd MMM yyyy, hh:mm a';
}
