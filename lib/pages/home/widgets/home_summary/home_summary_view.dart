import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_month_donut.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_month_totals.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_recent_list.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeSummaryView extends StatelessWidget {
  const HomeSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        HomeMonthTotals(),
        SizedBox(height: AppSpacing.xl),
        HomeMonthDonut(),
        Expanded(child: HomeRecentList()),
      ],
    );
  }
}
