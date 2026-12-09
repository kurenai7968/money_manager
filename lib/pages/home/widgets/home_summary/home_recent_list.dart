import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_transaction_button.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction/transaction_list.dart';

class HomeRecentList extends StatelessWidget {
  const HomeRecentList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.l,
            AppSpacing.xl,
            AppSpacing.l,
            AppSpacing.s,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              context.l10n.recent,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<HomeBloc, HomeState>(
            buildWhen: (previous, current) =>
                previous.days != current.days ||
                previous.categories != current.categories ||
                previous.accounts != current.accounts,
            builder: (context, state) {
              if (state.days.isEmpty) {
                return Center(child: Text(context.l10n.emptyMonth));
              }
              return TransactionList(
                days: state.days,
                categories: state.categories,
                accounts: state.accounts,
                locale: context.bookLocale,
                padding: const EdgeInsets.only(
                  bottom: HomeTransactionButton.listClearance,
                ),
                onReturned: () =>
                    context.read<HomeBloc>().add(const HomeInitialized()),
              );
            },
          ),
        ),
      ],
    );
  }
}
