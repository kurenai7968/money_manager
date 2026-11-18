import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/transaction_model.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/themes/account_book_palette.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction_note.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final String locale;
  final Map<int, CategoryModel>? categoriesById;
  final Map<int, AccountModel>? accountsById;
  final VoidCallback? onReturned;

  const TransactionItem({
    required this.transaction,
    required this.categories,
    required this.accounts,
    required this.locale,
    this.categoriesById,
    this.accountsById,
    this.onReturned,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final category = _category();
    final title = category == null
        ? _typeLabel(context)
        : category.labelFor(context.categoryLanguageCode);
    final note = transaction.note.trim();
    final accountLabel = _accountLabel(context.categoryLanguageCode);
    final muted = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: scheme.onSurfaceVariant);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: () => _open(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.l,
            vertical: AppSpacing.s,
          ),
          child: Row(
            children: [
              ExcludeSemantics(
                child: _TransactionIcon(
                  category: category,
                  type: transaction.type,
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _TitleLine(
                      title: title,
                      amount: _amount(),
                      color: _amountColor(context),
                    ),
                    if (note.isNotEmpty || accountLabel.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      _DetailLine(
                        note: note,
                        accountLabel: accountLabel,
                        style: muted,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) async {
    await context.push(AppRoutes.recordLocation(id: transaction.id));
    if (!context.mounted) {
      return;
    }
    onReturned?.call();
  }

  CategoryModel? _category() {
    final id = transaction.categoryId;
    if (id == null) {
      return null;
    }
    final indexed = categoriesById;
    if (indexed != null) {
      return indexed[id];
    }
    for (final item in categories) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  String _typeLabel(BuildContext context) {
    return switch (transaction.type) {
      TransactionType.expense => context.l10n.expense,
      TransactionType.income => context.l10n.income,
      TransactionType.transfer => context.l10n.transfer,
    };
  }

  String _accountLabel(String languageCode) {
    if (transaction.type == TransactionType.transfer) {
      final from = _accountName(transaction.fromAccountId, languageCode);
      final to = _accountName(transaction.toAccountId, languageCode);
      if (from.isEmpty) {
        return to;
      }
      if (to.isEmpty) {
        return from;
      }
      return '$from → $to';
    }
    return _accountName(transaction.accountId, languageCode);
  }

  String _accountName(int? id, String languageCode) {
    if (id == null) {
      return '';
    }
    final indexed = accountsById;
    if (indexed != null) {
      return indexed[id]?.labelFor(languageCode) ?? '';
    }
    for (final account in accounts) {
      if (account.id == id) {
        return account.labelFor(languageCode);
      }
    }
    return '';
  }

  String _amount() {
    final amount = transaction.amount;
    if (transaction.type == TransactionType.transfer) {
      return formatAmount(amount, locale: locale);
    }
    return formatAmount(
      transaction.type == TransactionType.expense ? -amount : amount,
      locale: locale,
      signed: true,
    );
  }

  Color _amountColor(BuildContext context) {
    if (transaction.type == TransactionType.transfer) {
      return Theme.of(context).colorScheme.onSurface;
    }
    return context.accountBookColor(
      income: transaction.type == TransactionType.income,
    );
  }
}

class _TitleLine extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;

  const _TitleLine({
    required this.title,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium;
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        const SizedBox(width: AppSpacing.s),
        Text(amount, maxLines: 1, style: style?.copyWith(color: color)),
      ],
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String note;
  final String accountLabel;
  final TextStyle? style;

  const _DetailLine({
    required this.note,
    required this.accountLabel,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: note.isEmpty
              ? const SizedBox.shrink()
              : TransactionNote(note: note, style: style),
        ),
        if (accountLabel.isNotEmpty) ...[
          const SizedBox(width: AppSpacing.s),
          Flexible(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                accountLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: style,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _TransactionIcon extends StatelessWidget {
  final CategoryModel? category;
  final TransactionType type;

  const _TransactionIcon({required this.category, required this.type});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final known = category;
    final IconData icon;
    final Color background;
    final Color foreground;
    if (known != null) {
      icon = AccountBookPalette.icon(known.icon);
      background = context.accountBookColor(
        income: type == TransactionType.income,
      );
      foreground = scheme.onPrimary;
    } else {
      background = scheme.surfaceContainerHighest;
      foreground = scheme.onSurface;
      icon = switch (type) {
        TransactionType.transfer => Icons.swap_horiz,
        _ => Icons.circle_outlined,
      };
    }
    return CircleAvatar(
      backgroundColor: background,
      child: Icon(icon, color: foreground),
    );
  }
}
