import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/extensions/locale_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/settings/widgets/settings_choice_sheet.dart';
import 'package:money_manager/pages/settings/widgets/settings_row.dart';

class LanguageSettingsRow extends StatelessWidget {
  final AppSettingModel setting;

  const LanguageSettingsRow({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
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
    );
  }
}
