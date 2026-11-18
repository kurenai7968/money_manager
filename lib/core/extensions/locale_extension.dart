import 'dart:ui';

import 'package:money_manager/l10n/app_localizations.dart';

extension LocaleExtension on Locale? {
  String label(AppLocalizations l10n) {
    return switch ((this?.languageCode, this?.countryCode)) {
      ('zh', 'CN') => l10n.simplifiedChinese,
      ('zh', _) => l10n.traditionalChinese,
      ('en', _) => l10n.english,
      _ => l10n.followSystem,
    };
  }
}
