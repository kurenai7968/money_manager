import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';

void main() {
  test('date conversions drop the time and keep the calendar day', () {
    final value = DateTime(2026, 3, 30, 23, 59);

    expect(value.dateOnly, DateTime(2026, 3, 30));
    expect(value.monthStart, DateTime(2026, 3));
    expect(value.isSameDate(DateTime(2026, 3, 30, 1)), isTrue);
    expect(value.isSameDate(DateTime(2026, 3, 31)), isFalse);
    expect(value.isSameMonth(DateTime(2026, 3, 1)), isTrue);
    expect(value.isSameMonth(DateTime(2026, 4, 30)), isFalse);
    expect(value.isoDate, '2026-03-30');
    expect(DateTime(2026, 1, 5).isoDate, '2026-01-05');
  });

  test('month shifts land on the first day and cross years', () {
    expect(DateTime(2026, 1, 31).monthShifted(1), DateTime(2026, 2));
    expect(DateTime(2026, 1, 15).monthShifted(-1), DateTime(2025, 12));
    expect(DateTime(2026, 3).monthIndex, DateTime(2026, 2).monthIndex + 1);
    expect(DateTime(2027, 1).monthIndex, DateTime(2026, 1).monthIndex + 12);
  });

  test('a missing day clamps to the first or last day of the month', () {
    expect(DateTime(2026, 3).withDay(15), DateTime(2026, 3, 15));
    expect(
      DateTime(2026, 3, 30).monthShifted(-1).withDay(30),
      DateTime(2026, 2, 28),
    );
    expect(
      DateTime(2024, 3, 30).monthShifted(-1).withDay(30),
      DateTime(2024, 2, 29),
    );
    expect(
      DateTime(2026, 3, 15).monthShifted(-1).withDay(15),
      DateTime(2026, 2, 15),
    );
    expect(
      DateTime(2026, 3, 31).monthShifted(1).withDay(31),
      DateTime(2026, 4, 30),
    );
    expect(DateTime(2026, 5).withDay(0), DateTime(2026, 5, 1));
  });
}
