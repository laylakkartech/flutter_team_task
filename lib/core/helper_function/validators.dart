class Validators {
  Validators._();

  static String? validateRequired(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required.';
    }

    return null;
  }

  static String? validateName(String? value) {
    final error = validateRequired(value, fieldName: 'Name');

    if (error != null) return error;

    if (value!.trim().length < 2) {
      return 'Name must contain at least 2 characters.';
    }

    return null;
  }

  static String? validateEmail(String? value) {
    final error = validateRequired(value, fieldName: 'Email');

    if (error != null) return error;

    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@"
      r"[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?"
      r"(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?)+$",
    );

    if (!emailRegex.hasMatch(value!.trim())) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  static String? validateUsername(String? value) {
    return validateRequired(value, fieldName: 'Username');
  }

  static String? validatePassword(String? value) {
    return validateRequired(value, fieldName: 'Password');
  }

  static String? validateRegisterPassword(String? value) {
    final error = validatePassword(value);
    if (error != null) return error;

    if (value!.length < 8) {
      return 'Password must be at least 8 characters.';
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter.';
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter.';
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number.';
    }

    return null;
  }
}
