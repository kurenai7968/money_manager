import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/models/transaction_model.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction_day_header.dart';
import 'package:money_manager/widgets/transaction_item.dart';

class TransactionList extends StatefulWidget {
  final List<DayAccountBook> days;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final String locale;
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
    final categoriesById = _firstById(
      widget.categories,
      (category) => category.id,
    );
    final accountsById = _firstById(widget.accounts, (account) => account.id);
    final entries = _entries();
    return ListView.builder(
      padding: widget.padding ?? const EdgeInsets.only(bottom: AppSpacing.s),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        return switch (entries[index]) {
          _DayHeaderEntry(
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
          _TransactionEntry(:final transaction, :final divider) => Column(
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

  List<_Entry> _entries() {
    final entries = <_Entry>[];
    for (final (index, day) in widget.days.indexed) {
      final collapsed = _collapsed.contains(day.day);
      entries.add(
        _DayHeaderEntry(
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
          _TransactionEntry(transaction: transaction, divider: itemIndex > 0),
        );
      }
    }
    return entries;
  }
}

sealed class _Entry {}

class _DayHeaderEntry extends _Entry {
  final DateTime day;
  final double expense;
  final bool first;
  final bool collapsed;

  _DayHeaderEntry({
    required this.day,
    required this.expense,
    required this.first,
    required this.collapsed,
  });
}

class _TransactionEntry extends _Entry {
  final TransactionModel transaction;
  final bool divider;

  _TransactionEntry({required this.transaction, required this.divider});
}

Map<int, T> _firstById<T>(List<T> items, int? Function(T item) idOf) {
  final index = <int, T>{};
  for (final item in items) {
    final id = idOf(item);
    if (id != null) {
      index.putIfAbsent(id, () => item);
    }
  }
  return index;
}
