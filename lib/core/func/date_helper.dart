/// تنسيق التاريخ والوقت بالعربي (من غير intl، حتى ما نحتاج initializeDateFormatting).

const List<String> _weekdays = [
  'الإثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];

const List<String> _weekdaysShort = [
  'إثنين',
  'ثلاثاء',
  'أربعاء',
  'خميس',
  'جمعة',
  'سبت',
  'أحد',
];

const List<String> _months = [
  'كانون الثاني',
  'شباط',
  'آذار',
  'نيسان',
  'أيار',
  'حزيران',
  'تموز',
  'آب',
  'أيلول',
  'تشرين الأول',
  'تشرين الثاني',
  'كانون الأول',
];

/// التاريخ بدون الوقت (منتصف الليل بتوقيت الجهاز)
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// DateTime.weekday: الإثنين = 1 ... الأحد = 7
String weekdayName(DateTime d) => _weekdays[d.weekday - 1];

String weekdayShortName(DateTime d) => _weekdaysShort[d.weekday - 1];

String monthName(DateTime d) => _months[d.month - 1];

/// "الجمعة 25 كانون الأول 2026"
String formatDate(DateTime d) =>
    '${weekdayName(d)} ${d.day} ${monthName(d)} ${d.year}';

/// "الجمعة 25 كانون الأول" (بدون السنة، للأزرار)
String formatDateShort(DateTime d) =>
    '${weekdayName(d)} ${d.day} ${monthName(d)}';

/// يحوّل "19:00" إلى "7:00 م". إذا الصيغة غلط بيرجّع النص متل ما هو.
String formatTime12(String hhmm) {
  final parts = hhmm.split(':');
  if (parts.length != 2) return hhmm;
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null) return hhmm;
  final h12 = hour % 12 == 0 ? 12 : hour % 12;
  final suffix = hour < 12 ? 'ص' : 'م';
  return '$h12:${minute.toString().padLeft(2, '0')} $suffix';
}
