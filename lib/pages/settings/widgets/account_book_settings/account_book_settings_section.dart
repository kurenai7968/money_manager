import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/categories_settings_row.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/color_settings_row.dart';
import 'package:money_manager/pages/settings/widgets/settings_section.dart';

class AccountBookSettingsSection extends StatelessWidget {
  final AppSettingModel setting;

  const AccountBookSettingsSection({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.accountBook,
      children: [
        ColorSettingsRow(setting: setting),
        const CategoriesSettingsRow(),
      ],
    );
  }
}
