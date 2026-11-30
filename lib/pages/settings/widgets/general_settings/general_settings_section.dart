import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/settings/widgets/general_settings/appearance_settings_row.dart';
import 'package:money_manager/pages/settings/widgets/general_settings/language_settings_row.dart';
import 'package:money_manager/pages/settings/widgets/general_settings/week_start_settings_row.dart';
import 'package:money_manager/pages/settings/widgets/settings_section.dart';

class GeneralSettingsSection extends StatelessWidget {
  final AppSettingModel setting;

  const GeneralSettingsSection({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.general,
      children: [
        LanguageSettingsRow(setting: setting),
        AppearanceSettingsRow(setting: setting),
        WeekStartSettingsRow(setting: setting),
      ],
    );
  }
}
