import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_bloc.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_app_bar.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_body.dart';

class AnalysisPage extends StatelessWidget {
  const AnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AnalysisBloc(accountBook: context.read())
            ..add(const AnalysisInitialized()),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
          return BlocBuilder<AnalysisBloc, AnalysisState>(
            builder: (context, state) {
              return Scaffold(
                appBar: AnalysisAppBar(
                  kind: state.kind,
                  onKind: (kind) => context.read<AnalysisBloc>().add(
                    AnalysisKindSelected(kind),
                  ),
                ),
                body: AnalysisBody(
                  rollup: state.rollup,
                  categories: state.categories,
                  accounts: state.accounts,
                  locale: context.formatLocale(appSetting),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
