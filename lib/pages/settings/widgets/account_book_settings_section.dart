import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_event.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_state.dart';
import 'package:money_manager/core/extensions/account_book_color_extension.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/enums/account_book_color.dart';
import 'package:money_manager/pages/settings/widgets/settings_choice_sheet.dart';
import 'package:money_manager/pages/settings/widgets/settings_row.dart';
import 'package:money_manager/pages/settings/widgets/settings_section.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/themes/account_book_palette.dart';
import 'package:money_manager/themes/app_themes.dart';

class AccountBookSettingsSection extends StatelessWidget {
  const AccountBookSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingBloc, AppSettingState>(
      builder: (context, state) {
        final setting = state.appSetting;
        return SettingsSection(
          title: context.l10n.accountBook,
          children: [
            SettingsRow(
              title: context.l10n.color,
              value: _pairLabel(context.l10n, setting.colorPair),
              leadings: [
                _colorDot(setting.expenseColor),
                _colorDot(setting.incomeColor),
              ],
              onTap: () => showSettingsChoice<AccountBookColorPair>(
                context,
                title: context.l10n.color,
                options: [
                  for (final pair in AccountBookColorPair.values)
                    (pair, _pairLabel(context.l10n, pair)),
                ],
                selected: setting.colorPair,
                leading: _pairDots,
                onSelected: (value) {
                  context.read<AppSettingBloc>().add(
                    AppSettingColorPairChanged(colorPair: value),
                  );
                },
              ),
            ),
            ListTile(
              title: Text(context.l10n.categories),
              subtitle: Text(context.l10n.expenseAndIncome),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRoutes.categories.path),
            ),
          ],
        );
      },
    );
  }
}

String _pairLabel(AppLocalizations l10n, AccountBookColorPair pair) {
  return '${pair.expense.label(l10n)} / ${pair.income.label(l10n)}';
}

Widget _pairDots(AccountBookColorPair pair) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _colorDot(pair.expense),
      const SizedBox(width: AppSpacing.xs),
      _colorDot(pair.income),
    ],
  );
}

Widget _colorDot(AccountBookColor color) {
  return DecoratedBox(
    decoration: BoxDecoration(
      color: AccountBookPalette.of(color),
      shape: BoxShape.circle,
    ),
    child: const SizedBox.square(dimension: 12),
  );
}
