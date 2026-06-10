class Validators {
  const Validators._();

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final phoneRegex = RegExp(r'^[6-9]\d{9}$');
    if (!phoneRegex.hasMatch(value.replaceAll(' ', ''))) {
      return 'Please enter a valid 10-digit mobile number';
    }
    return null;
  }

  static String? gstNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final gstRegex = RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    if (!gstRegex.hasMatch(value.toUpperCase())) {
      return 'Please enter a valid GST number';
    }
    return null;
  }

  static String? panNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    if (!panRegex.hasMatch(value.toUpperCase())) {
      return 'Please enter a valid PAN number';
    }
    return null;
  }

  static String? pincode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final pincodeRegex = RegExp(r'^[1-9]\d{5}$');
    if (!pincodeRegex.hasMatch(value)) {
      return 'Please enter a valid 6-digit pincode';
    }
    return null;
  }

  static String? number(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    return null;
  }

  static String? positiveNumber(String? value) {
    final error = number(value);
    if (error != null) return error;
    if (double.parse(value!) <= 0) {
      return 'Value must be greater than 0';
    }
    return null;
  }

  static String? minLength(int min, String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (value.length < min) {
      return 'Must be at least $min characters';
    }
    return null;
  }

  static String? maxLength(int max, String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (value.length > max) {
      return 'Must not exceed $max characters';
    }
    return null;
  }
}
