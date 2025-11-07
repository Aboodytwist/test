class StringUtils {
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static bool isPalindrome(String text) {
    final cleaned = text.replaceAll(' ', '').toLowerCase();
    return cleaned == cleaned.split('').reversed.join('');
  }

  static int countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.trim().split(RegExp(r'\s+')).length;
  }

  static String reverse(String text) {
    return text.split('').reversed.join('');
    }
}