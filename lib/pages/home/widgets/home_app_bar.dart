import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/models/home_account_pick.dart';
import 'package:money_manager/pages/home/widgets/home_account/home_account_button.dart';
import 'package:money_manager/pages/home/widgets/home_account/home_account_sheet.dart';
import 'package:money_manager/pages/home/widgets/home_bar_icon_button.dart';
import 'package:money_manager/pages/home/widgets/home_month/home_month_dialog.dart';
import 'package:money_manager/pages/home/widgets/home_month/home_month_title.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_sheet.dart';
import 'package:money_manager/widgets/base_app_bar.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<AccountModel> accounts;
  final int? selectedAccountId;
  final DateTime month;
  final HomeView view;
  final Locale locale;
  final ValueChanged<int?> onAccountSelected;
  final ValueChanged<int> onMonthShifted;
  final ValueChanged<DateTime> onMonthSelected;
  final VoidCallback onViewToggled;

  const HomeAppBar({
    required this.accounts,
    required this.selectedAccountId,
    required this.month,
    required this.view,
    required this.locale,
    required this.onAccountSelected,
    required this.onMonthShifted,
    required this.onMonthSelected,
    required this.onViewToggled,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final calendar = view == HomeView.summary;
    return BaseAppBar(
      centerTitle: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxAccount =
                (constraints.maxWidth - HomeBarIconButton.extent * 3 - 96)
                    .clamp(48.0, 152.0);
            return Row(
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxAccount),
                  child: HomeAccountButton(
                    label: _accountLabel(context),
                    tooltip: context.l10n.chooseAccount,
                    onPressed: () => _pickAccount(context),
                  ),
                ),
                Expanded(
                  child: HomeMonthTitle(
                    month: month,
                    locale: locale,
                    onPrevious: () => onMonthShifted(-1),
                    onNext: () => onMonthShifted(1),
                    onPick: () => _pickMonth(context),
                  ),
                ),
                HomeBarIconButton(
                  tooltip: calendar
                      ? context.l10n.showCalendar
                      : context.l10n.showSummary,
                  icon: calendar
                      ? Icons.calendar_today_outlined
                      : Icons.bar_chart,
                  onPressed: onViewToggled,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _pickAccount(BuildContext context) async {
    final picked = await showAccountBookSheet<HomeAccountPick>(
      context: context,
      maxHeightFactor: 0.5,
      builder: (context) {
        return HomeAccountSheet(
          accounts: [
            for (final account in accounts)
              if (!account.isDelete) account,
          ],
          selectedId: selectedAccountId,
        );
      },
    );
    if (picked != null && context.mounted) {
      onAccountSelected(picked.accountId);
    }
  }

  Future<void> _pickMonth(BuildContext context) async {
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (context) => HomeMonthDialog(month: month, locale: locale),
    );
    if (picked != null && context.mounted) {
      onMonthSelected(picked);
    }
  }

  String _accountLabel(BuildContext context) {
    if (selectedAccountId == null) {
      return context.l10n.allAccounts;
    }
    for (final account in accounts) {
      if (account.id == selectedAccountId) {
        return account.labelFor(context.categoryLanguageCode);
      }
    }
    return context.l10n.allAccounts;
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
