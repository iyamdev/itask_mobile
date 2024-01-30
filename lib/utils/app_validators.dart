class AppValidators {
  static String? validateMinChar(
    String? value, {
    String? label,
    int? min,
    int? max,
  }) {
    if (value == null || value.isEmpty) {
      return label != null ? 'Masukkan $label' : 'Harus Diisi';
    } else if (min != null && value.length < min) {
      return 'Minimal $min Karakter';
    } else if (max != null && value.length > max) {
      return 'Maksimal $max Karakter';
    }
    return null;
  }

  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Mohon Isi Email';
    }

    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Email tidak valid';
    }
    return null;
  }
}
