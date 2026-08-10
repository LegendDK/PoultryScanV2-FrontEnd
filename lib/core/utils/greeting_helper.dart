class GreetingHelper {
  static String greeting({bool isEnglish = false}) {
    final hour = DateTime.now().hour;

    if (hour < 11) {
      return isEnglish ? "Good Morning" : "Selamat Pagi";
    }

    if (hour < 15) {
      return isEnglish ? "Good Afternoon" : "Selamat Siang";
    }

    if (hour < 18) {
      return isEnglish ? "Good Evening" : "Selamat Sore";
    }

    return isEnglish ? "Good Night" : "Selamat Malam";
  }
}
