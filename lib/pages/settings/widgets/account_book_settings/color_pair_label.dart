import 'package:money_manager/core/extensions/account_book_color_extension.dart';
import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/enums/account_book_color.dart';

extension ColorPairLabel on AccountBookColorPair {
  String label(AppLocalizations l10n) {
    return '${expense.label(l10n)} / ${income.label(l10n)}';
  }
}
