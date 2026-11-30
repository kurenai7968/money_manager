import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/models/enums/account_book_color.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/color_dot.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/color_pair_dots.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/color_pair_label.dart';
import 'package:money_manager/pages/settings/widgets/settings_choice_sheet.dart';
import 'package:money_manager/pages/settings/widgets/settings_row.dart';

class ColorSettingsRow extends StatelessWidget {
  final AppSettingModel setting;

  const ColorSettingsRow({required this.setting, super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
      title: context.l10n.color,
      value: setting.colorPair.label(context.l10n),
      leadings: [
        ColorDot(color: setting.expenseColor),
        ColorDot(color: setting.incomeColor),
      ],
      onTap: () => showSettingsChoice<AccountBookColorPair>(
        context,
        title: context.l10n.color,
        options: [
          for (final pair in AccountBookColorPair.values)
            (pair, pair.label(context.l10n)),
        ],
        selected: setting.colorPair,
        leading: (pair) => ColorPairDots(pair: pair),
        onSelected: (value) {
          context.read<AppSettingBloc>().add(
            AppSettingColorPairChanged(colorPair: value),
          );
        },
      ),
    );
  }
}
