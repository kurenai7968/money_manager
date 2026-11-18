import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_event.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_state.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/extensions/first_day_of_week_extension.dart';
import 'package:money_manager/core/extensions/locale_extension.dart';
import 'package:money_manager/models/enums/app_theme_mode.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/settings/widgets/settings_choice_sheet.dart';
import 'package:money_manager/pages/settings/widgets/settings_row.dart';
import 'package:money_manager/pages/settings/widgets/settings_section.dart';

class GeneralSettingsSection extends StatelessWidget {
  const GeneralSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingBloc, AppSettingState>(
      builder: (context, state) {
        final setting = state.appSetting;
        return SettingsSection(
          title: context.l10n.general,
          children: [
            SettingsRow(
              title: context.l10n.language,
              value: setting.locale.label(context.l10n),
              onTap: () => showSettingsChoice<(String, String)>(
                context,
                title: context.l10n.language,
                options: [
                  (('', ''), context.l10n.followSystem),
                  (('zh', ''), context.l10n.traditionalChinese),
                  (('zh', 'CN'), context.l10n.simplifiedChinese),
                  (('en', ''), context.l10n.english),
                ],
                selected: (setting.languageCode, setting.countryCode),
                onSelected: (value) {
                  context.read<AppSettingBloc>().add(
                    AppSettingLanguageChanged(
                      languageCode: value.$1,
                      countryCode: value.$2,
                    ),
                  );
                },
              ),
            ),
            SettingsRow(
              title: context.l10n.appearance,
              value: switch (setting.appThemeMode) {
                AppThemeMode.light => context.l10n.light,
                AppThemeMode.dark => context.l10n.dark,
                AppThemeMode.system => context.l10n.followSystem,
              },
              onTap: () => showSettingsChoice<AppThemeMode>(
                context,
                title: context.l10n.appearance,
                options: [
                  (AppThemeMode.system, context.l10n.followSystem),
                  (AppThemeMode.light, context.l10n.light),
                  (AppThemeMode.dark, context.l10n.dark),
                ],
                selected: setting.appThemeMode,
                onSelected: (value) {
                  context.read<AppSettingBloc>().add(
                    AppSettingThemeModeChanged(appThemeMode: value),
                  );
                },
              ),
            ),
            SettingsRow(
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
            ),
          ],
        );
      },
    );
  }
}
