import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/record/widgets/record_date_dialog.dart';
import 'package:money_manager/pages/record/widgets/record_type_bar.dart';
import 'package:money_manager/widgets/base_app_bar.dart';
import 'package:money_manager/widgets/confirm_delete_dialog.dart';

class RecordAppBar extends StatelessWidget implements PreferredSizeWidget {
  final DateTime date;
  final int? transactionId;
  final TransactionType type;
  final Locale locale;
  final FirstDayOfWeek firstDayOfWeek;
  final ValueChanged<TransactionType> onType;
  final VoidCallback onDelete;
  final ValueChanged<DateTime> onDate;

  const RecordAppBar({
    required this.date,
    required this.transactionId,
    required this.type,
    required this.locale,
    required this.firstDayOfWeek,
    required this.onType,
    required this.onDelete,
    required this.onDate,
    super.key,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + RecordTypeBar.height);

  @override
  Widget build(BuildContext context) {
    return BaseAppBar(
      title: TextButton(
        onPressed: () => _pickDate(context),
        child: Text(
          _title(locale, date),
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      actions: [
        if (transactionId != null)
          TextButton(
            onPressed: () => _delete(context),
            child: Text(context.l10n.delete),
          ),
      ],
      bottom: RecordTypeBar(selected: type, onSelected: onType),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      context.l10n.deleteTransactionMessage,
    );
    if (confirmed && context.mounted) {
      onDelete();
    }
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (context) {
        return RecordDateDialog(
          initial: date,
          firstDayOfWeek: firstDayOfWeek,
          locale: locale,
        );
      },
    );
    if (picked != null) {
      onDate(picked);
    }
  }
}

String _title(Locale locale, DateTime date) {
  return locale.languageCode == 'zh'
      ? cachedDateFormat(locale, 'M月d日').format(date)
      : cachedMonthDay(locale).format(date);
}
