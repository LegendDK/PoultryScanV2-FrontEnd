class GreetingHelper {
  static String greeting() {
    final hour = DateTime.now().hour;

    if (hour < 11) {
      return "Selamat Pagi";
    }

    if (hour < 15) {
      return "Selamat Siang";
    }

    if (hour < 18) {
      return "Selamat Sore";
    }

    return "Selamat Malam";
  }
}