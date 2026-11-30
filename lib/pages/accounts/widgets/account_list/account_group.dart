import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/accounts/models/account_line.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/account_section_label.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/account_sliver.dart';

class AccountGroup extends StatelessWidget {
  final String title;
  final List<AccountLine> lines;
  final Locale locale;
  final ValueChanged<List<int>> onReorder;

  const AccountGroup({
    required this.title,
    required this.lines,
    required this.locale,
    required this.onReorder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(child: AccountSectionLabel(title)),
        AccountSliver(lines: lines, locale: locale, onReorder: onReorder),
      ],
    );
  }
}
