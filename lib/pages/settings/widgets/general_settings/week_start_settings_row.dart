import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/extensions/first_day_of_week_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/settings/widgets/settings_choice_sheet.dart';
import 'package:money_manager/pages/settings/widgets/settings_row.dart';

class WeekStartSettingsRow extends StatelessWidget {
  final AppSettingModel setting;

  const WeekStartSettingsRow({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
      title: context.l10n.weekStart,
      value: setting.firstDayOfWeek.label(context.l10n),
      onTap: () => showSettingsChoice<FirstDayOfWeek>(
        context,
        title: context.l10n.weekStart,
        options: [
          for (final day in FirstDayOfWeek.values)
            (day, day.label(context.l10n)),
        ],
        selected: setting.firstDayOfWeek,
        onSelected: (value) {
          context.read<AppSettingBloc>().add(
            AppSettingFirstDayOfWeekChanged(firstDayOfWeek: value),
          );
        },
      ),
    );
  }
}
