import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction/first_by_id.dart';
import 'package:money_manager/widgets/transaction/transaction_day_header.dart';
import 'package:money_manager/widgets/transaction/transaction_item.dart';
import 'package:money_manager/widgets/transaction/transaction_list_entry.dart';

class TransactionList extends StatefulWidget {
  final List<DayAccountBook> days;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final Locale locale;
  final EdgeInsets? padding;
  final VoidCallback? onReturned;

  const TransactionList({
    required this.days,
    required this.categories,
    required this.accounts,
    required this.locale,
    this.padding,
    this.onReturned,
    super.key,
  });

  @override
  State<TransactionList> createState() => _TransactionListState();
}

class _TransactionListState extends State<TransactionList> {
  final _collapsed = <DateTime>{};

  void _toggle(DateTime day) {
    setState(() {
      if (!_collapsed.remove(day)) {
        _collapsed.add(day);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoriesById = firstById(
      widget.categories,
      (category) => category.id,
    );
    final accountsById = firstById(widget.accounts, (account) => account.id);
    final entries = _entries();
    return ListView.builder(
      padding: widget.padding ?? const EdgeInsets.only(bottom: AppSpacing.s),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        return switch (entries[index]) {
          TransactionDayEntry(
            :final day,
            :final expense,
            :final first,
            :final collapsed,
          ) =>
            TransactionDayHeader(
              day: day,
              expense: expense,
              locale: widget.locale,
              first: first,
              collapsed: collapsed,
              onToggle: () => _toggle(day),
            ),
          TransactionRowEntry(:final transaction, :final divider) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (divider)
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.outline,
                ),
              TransactionItem(
                transaction: transaction,
                categories: widget.categories,
                accounts: widget.accounts,
                categoriesById: categoriesById,
                accountsById: accountsById,
                locale: widget.locale,
                onReturned: widget.onReturned,
              ),
            ],
          ),
        };
      },
    );
  }

  List<TransactionListEntry> _entries() {
    final entries = <TransactionListEntry>[];
    for (final (index, day) in widget.days.indexed) {
      final collapsed = _collapsed.contains(day.day);
      entries.add(
        TransactionDayEntry(
          day: day.day,
          expense: day.expense,
          first: index == 0,
          collapsed: collapsed,
        ),
      );
      if (collapsed) {
        continue;
      }
      for (final (itemIndex, transaction) in day.transactions.indexed) {
        entries.add(
          TransactionRowEntry(transaction: transaction, divider: itemIndex > 0),
        );
      }
    }
    return entries;
  }
}
