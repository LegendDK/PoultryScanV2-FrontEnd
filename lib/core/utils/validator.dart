class Validator {
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Nama wajib diisi";
    }

    if (value.trim().length < 3) {
      return "Nama minimal 3 karakter";
    }

    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email wajib diisi";
    }

    final regex = RegExp(
      r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!regex.hasMatch(value.trim())) {
      return "Format email tidak valid";
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "Password wajib diisi";
    }

    if (value.length < 8) {
      return "Password minimal 8 karakter";
    }

    return null;
  }

  static String? confirmPassword(
      String? password,
      String? confirm,
      ) {
    if (confirm == null || confirm.isEmpty) {
      return "Konfirmasi password wajib diisi";
    }

    if (password != confirm) {
      return "Password tidak sama";
    }

    return null;
  }
}