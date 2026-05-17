class ValidatorHelper {

  static String? validateEmail(
      String? value,
      ) {

    if (value == null ||
        value.isEmpty) {

      return 'Email required';
    }

    if (!value.contains('@')) {

      return 'Invalid email';
    }

    return null;
  }

  static String? validatePhone(
      String? value,
      ) {

    if (value == null ||
        value.isEmpty) {

      return 'Phone required';
    }

    if (value.length < 10) {

      return 'Invalid phone';
    }

    return null;
  }

  static String? validateRequired(
      String? value,
      ) {

    if (value == null ||
        value.trim().isEmpty) {

      return 'Field required';
    }

    return null;
  }
}