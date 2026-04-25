class ValidationUtils {
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return emailRegex.hasMatch(email);
  }

  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^[0-9+\-\s()]+$');
    return phoneRegex.hasMatch(phone) && phone.length >= 10;
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  static String? validateEmail(String? value) {
    if (!isNotEmpty(value)) {
      return 'Email is required';
    }
    if (!isValidEmail(value!)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (!isNotEmpty(value)) {
      return 'Password is required';
    }
    if (!isValidPassword(value!)) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (!isNotEmpty(value)) {
      return 'Phone is required';
    }
    if (!isValidPhone(value!)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (!isNotEmpty(value)) {
      return 'Name is required';
    }
    if (value!.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }
}
