import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/core/extensions/locale_extension.dart';
import 'package:money_manager/l10n/app_localizations_en.dart';
import 'package:money_manager/models/app_setting_model.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('app setting locale label names the stored language', () {
    expect(const AppSettingModel().locale.label(l10n), 'System');
    expect(
      const AppSettingModel(languageCode: 'zh').locale.label(l10n),
      'Traditional Chinese',
    );
    expect(
      const AppSettingModel(
        languageCode: 'zh',
        countryCode: 'TW',
      ).locale.label(l10n),
      'Traditional Chinese',
    );
    expect(
      const AppSettingModel(
        languageCode: 'zh',
        countryCode: 'CN',
      ).locale.label(l10n),
      'Simplified Chinese',
    );
    expect(
      const AppSettingModel(languageCode: 'en').locale.label(l10n),
      'English',
    );
    expect(
      const AppSettingModel(languageCode: 'ja').locale.label(l10n),
      'System',
    );
  });
}
