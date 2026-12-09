import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/account_book_settings_section.dart';
import 'package:money_manager/pages/settings/widgets/general_settings/general_settings_section.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final setting = context.appSetting;
    return ListView(
      children: [
        GeneralSettingsSection(setting: setting),
        AccountBookSettingsSection(setting: setting),
      ],
    );
  }
}
