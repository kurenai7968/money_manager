import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/account_book_settings_section.dart';
import 'package:money_manager/pages/settings/widgets/general_settings/general_settings_section.dart';

class SettingsBody extends StatelessWidget {
  final AppSettingModel setting;

  const SettingsBody({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        GeneralSettingsSection(setting: setting),
        AccountBookSettingsSection(setting: setting),
      ],
    );
  }
}
