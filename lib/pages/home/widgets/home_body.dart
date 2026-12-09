import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_calendar/home_calendar_view.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_summary_view.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, HomeView>(
      selector: (state) => state.view,
      builder: (context, view) {
        return view == HomeView.summary
            ? const HomeSummaryView()
            : const HomeCalendarView();
      },
    );
  }
}
