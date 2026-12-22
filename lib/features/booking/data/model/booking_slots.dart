import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/util/app_constants.dart';

/// قواعد أوقات وأيام الحجز (منطق صرف، بدون Flutter).
abstract class BookingSlots {
  /// كل الأوقات اليومية: "12:00" ... "23:00"
  static List<String> get all => [
    for (
      var h = AppConstants.bookingFirstHour;
      h <= AppConstants.bookingLastHour;
      h++
    )
      '${h.toString().padLeft(2, '0')}:00',
  ];

  /// الأيام المتاحة للحجز: اليوم + الأيام الجاية
  static List<DateTime> upcomingDays(DateTime now) {
    final today = dateOnly(now);
    return [
      for (var i = 0; i < AppConstants.bookingDaysAhead; i++)
        DateTime(today.year, today.month, today.day + i),
    ];
  }

  /// الوقت متاح إذا بعد "هلأ" بـ [AppConstants.bookingLeadTime] على الأقل
  static bool isAvailable(DateTime date, String time, DateTime now) {
    final parts = time.split(':');
    final start = DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
    return start.isAfter(now.add(AppConstants.bookingLeadTime));
  }

  /// الأوقات المتاحة بيوم معين
  static List<String> availableFor(DateTime date, DateTime now) => [
    for (final time in all)
      if (isAvailable(date, time, now)) time,
  ];

  /// أول يوم فيه وقت متاح (اليوم، وإذا انتهت أوقاتو فبكرا...)
  static DateTime firstBookableDate(DateTime now) {
    final days = upcomingDays(now);
    return days.firstWhere(
      (day) => availableFor(day, now).isNotEmpty,
      orElse: () => days.first,
    );
  }
}
