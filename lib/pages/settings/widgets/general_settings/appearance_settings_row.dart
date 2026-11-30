import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/models/enums/app_theme_mode.dart';
import 'package:money_manager/pages/settings/widgets/settings_choice_sheet.dart';
import 'package:money_manager/pages/settings/widgets/settings_row.dart';

class AppearanceSettingsRow extends StatelessWidget {
  final AppSettingModel setting;

  const AppearanceSettingsRow({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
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
    );
  }
}
