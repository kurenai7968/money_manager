import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings_section.dart';
import 'package:money_manager/pages/settings/widgets/general_settings_section.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [GeneralSettingsSection(), AccountBookSettingsSection()],
    );
  }
}
