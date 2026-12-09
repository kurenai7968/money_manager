import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_kind_switch.dart';
import 'package:money_manager/widgets/base_app_bar.dart';

class AnalysisAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AnalysisAppBar({super.key});

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + AnalysisKindSwitch.height);

  @override
  Widget build(BuildContext context) {
    return BaseAppBar(
      title: Text(context.l10n.analysis),
      bottom: const AnalysisKindSwitch(),
    );
  }
}
