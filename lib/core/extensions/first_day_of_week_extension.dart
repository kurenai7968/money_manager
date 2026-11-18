import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';

extension FirstDayOfWeekExtension on FirstDayOfWeek {
  String label(AppLocalizations l10n) {
    return switch (this) {
      FirstDayOfWeek.monday => l10n.monday,
      FirstDayOfWeek.tuesday => l10n.tuesday,
      FirstDayOfWeek.wednesday => l10n.wednesday,
      FirstDayOfWeek.thursday => l10n.thursday,
      FirstDayOfWeek.friday => l10n.friday,
      FirstDayOfWeek.saturday => l10n.saturday,
      FirstDayOfWeek.sunday => l10n.sunday,
    };
  }
}
