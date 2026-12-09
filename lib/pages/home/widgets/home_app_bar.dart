import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_app_bar_title.dart';
import 'package:money_manager/widgets/base_app_bar.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.accounts != current.accounts ||
          previous.selectedAccountId != current.selectedAccountId ||
          previous.month != current.month ||
          previous.view != current.view,
      builder: (context, state) {
        return BaseAppBar(
          centerTitle: false,
          titleSpacing: 0,
          title: HomeAppBarTitle(
            accounts: state.accounts,
            selectedAccountId: state.selectedAccountId,
            month: state.month,
            view: state.view,
          ),
        );
      },
    );
  }
}
