class AuthFieldValidator {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    } else if (value.length < 4) {
      return "Name must be at least 3 digit long";
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }

    // Strip spaces, dashes, etc.
    final cleaned = value.replaceAll(RegExp(r'[\s\-]'), '');

    // Nepali mobile numbers: 98XXXXXXXX or 97XXXXXXXX (10 digits, no country code)
    final localPattern = RegExp(r'^(98|97)\d{8}$');

    // or +97798XXXXXXXX / +97797XXXXXXXX (with country code)
    final withCountryCodePattern = RegExp(r'^\+977(98|97)\d{8}$');

    if (localPattern.hasMatch(cleaned) ||
        withCountryCodePattern.hasMatch(cleaned)) {
      return null;
    }

    return 'Enter a valid phone number';
  }
}
