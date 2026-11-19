import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/settings/widgets/settings_app_bar.dart';
import 'package:money_manager/pages/settings/widgets/settings_body.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
      selector: (state) => state.appSetting,
      builder: (context, setting) {
        return Scaffold(
          appBar: const SettingsAppBar(),
          body: SettingsBody(setting: setting),
        );
      },
    );
  }
}
