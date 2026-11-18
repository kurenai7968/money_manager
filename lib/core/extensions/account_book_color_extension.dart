import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/enums/account_book_color.dart';

extension AccountBookColorExtension on AccountBookColor {
  String label(AppLocalizations l10n) {
    return switch (this) {
      AccountBookColor.coral => l10n.colorCoral,
      AccountBookColor.red => l10n.colorRed,
      AccountBookColor.blue => l10n.colorBlue,
      AccountBookColor.amber => l10n.colorAmber,
      AccountBookColor.teal => l10n.colorTeal,
      AccountBookColor.pink => l10n.colorPink,
      AccountBookColor.green => l10n.colorGreen,
      AccountBookColor.slate => l10n.colorSlate,
    };
  }
}
