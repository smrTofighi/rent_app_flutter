// متد برای تبدیل اعداد انگلیسی به فارسی
String convertToPersianNumber(String input) {
  const english = ['0','1','2','3','4','5','6','7','8','9'];
  const persian  = ['۰','۱','۲','۳','۴','۵','۶','۷','۸','۹'];

  for (int i = 0; i < english.length; i++) {
    input = input.replaceAll(english[i], persian[i]);
  }
  return input;
}

// متد برای گذاشتن کاما هر سه رقم
String addCommaToNumber(int number) {
  final str = number.toString();
  final reg = RegExp(r'\B(?=(\d{3})+(?!\d))');
  return str.replaceAllMapped(reg, (match) => ',');
}