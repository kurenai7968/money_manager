extension DateTimeExtension on DateTime {
  DateTime get dateOnly => DateTime(year, month, day);

  DateTime get monthStart => monthShifted(0);

  bool isSameDate(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  bool isSameMonth(DateTime other) =>
      year == other.year && month == other.month;

  DateTime monthShifted(int offset) => DateTime(year, month + offset);

  DateTime withDay(int day) {
    final last = DateTime(year, month + 1, 0).day;
    if (day < 1) {
      return DateTime(year, month, 1);
    }
    if (day > last) {
      return DateTime(year, month, last);
    }
    return DateTime(year, month, day);
  }

  int get monthIndex => year * 12 + month;

  String get isoDate {
    final monthText = month.toString().padLeft(2, '0');
    final dayText = day.toString().padLeft(2, '0');
    return '$year-$monthText-$dayText';
  }
}
