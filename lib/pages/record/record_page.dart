import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/models/amount_expression.dart';
import 'package:money_manager/pages/record/widgets/record_amount.dart';
import 'package:money_manager/pages/record/widgets/record_app_bar.dart';
import 'package:money_manager/pages/record/widgets/record_keypad.dart';
import 'package:money_manager/pages/record/widgets/record_meta.dart';
import 'package:money_manager/pages/record/widgets/record_picker.dart';
import 'package:money_manager/pages/record/widgets/record_type_bar.dart';

class RecordPage extends StatelessWidget {
  final int? transactionId;
  final TransactionType? initialType;
  final int? initialAccountId;

  const RecordPage({
    this.transactionId,
    this.initialType,
    this.initialAccountId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RecordBloc(accountBook: context.read())
        ..add(
          RecordInitialized(
            transactionId: transactionId,
            initialType: initialType,
            initialAccountId: initialAccountId,
          ),
        ),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
          final locale = context.formatLocale(appSetting);
          return BlocListener<RecordBloc, RecordState>(
            listenWhen: (previous, current) =>
                current.closePage && !previous.closePage,
            listener: (context, state) => context.pop(),
            child: Scaffold(
              appBar: _RecordAppBar(
                locale: locale,
                firstDayOfWeek: appSetting.firstDayOfWeek,
              ),
              body: const SafeArea(top: false, child: _RecordColumn()),
            ),
          );
        },
      ),
    );
  }
}

class _RecordAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String locale;
  final FirstDayOfWeek firstDayOfWeek;

  const _RecordAppBar({required this.locale, required this.firstDayOfWeek});

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + RecordTypeBar.height);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordBloc, RecordState>(
      buildWhen: (previous, current) =>
          previous.date != current.date ||
          previous.transactionId != current.transactionId ||
          previous.type != current.type,
      builder: (context, state) {
        return RecordAppBar(
          date: state.date,
          transactionId: state.transactionId,
          type: state.type,
          locale: locale,
          firstDayOfWeek: firstDayOfWeek,
          onType: (type) =>
              context.read<RecordBloc>().add(RecordTypeSelected(type)),
          onDelete: () =>
              context.read<RecordBloc>().add(const RecordDeletePressed()),
          onDate: (date) =>
              context.read<RecordBloc>().add(RecordDateSelected(date)),
        );
      },
    );
  }
}

class _RecordColumn extends StatelessWidget {
  const _RecordColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocBuilder<RecordBloc, RecordState>(
            buildWhen: (previous, current) =>
                previous.type != current.type ||
                previous.visibleCategories != current.visibleCategories ||
                previous.accounts != current.accounts ||
                previous.categoryId != current.categoryId ||
                previous.fromId != current.fromId ||
                previous.toId != current.toId,
            builder: (context, state) {
              return RecordPicker(
                type: state.type,
                categories: state.visibleCategories,
                accounts: state.accounts,
                categoryId: state.categoryId,
                fromId: state.fromId,
                toId: state.toId,
                onCategory: (id) =>
                    context.read<RecordBloc>().add(RecordCategorySelected(id)),
                onFrom: (id) => context.read<RecordBloc>().add(
                  RecordTransferFromSelected(id),
                ),
                onTo: (id) => context.read<RecordBloc>().add(
                  RecordTransferToSelected(id),
                ),
              );
            },
          ),
        ),
        BlocSelector<RecordBloc, RecordState, RecordError>(
          selector: (state) => state.error,
          builder: (context, error) => RecordErrorText(error: error),
        ),
        BlocSelector<RecordBloc, RecordState, AmountExpression>(
          selector: (state) => state.expression,
          builder: (context, expression) =>
              RecordAmount(expression: expression),
        ),
        BlocBuilder<RecordBloc, RecordState>(
          buildWhen: (previous, current) =>
              previous.note != current.note ||
              previous.type != current.type ||
              previous.accounts != current.accounts ||
              previous.accountId != current.accountId,
          builder: (context, state) {
            return RecordMeta(
              note: state.note,
              type: state.type,
              accounts: state.accounts,
              accountId: state.accountId,
              onNote: (note) =>
                  context.read<RecordBloc>().add(RecordNoteChanged(note)),
              onAccount: (id) =>
                  context.read<RecordBloc>().add(RecordAccountSelected(id)),
            );
          },
        ),
        BlocSelector<RecordBloc, RecordState, AmountExpression>(
          selector: (state) => state.expression,
          builder: (context, expression) {
            return RecordKeypad(
              expression: expression,
              onDigit: (digit) =>
                  context.read<RecordBloc>().add(RecordDigitPressed(digit)),
              onDoubleZero: () => context.read<RecordBloc>().add(
                const RecordDoubleZeroPressed(),
              ),
              onDecimal: () =>
                  context.read<RecordBloc>().add(const RecordDecimalPressed()),
              onBackspace: () => context.read<RecordBloc>().add(
                const RecordBackspacePressed(),
              ),
              onClear: () =>
                  context.read<RecordBloc>().add(const RecordClearPressed()),
              onOperator: (operator) => context.read<RecordBloc>().add(
                RecordOperatorPressed(operator),
              ),
              onEquals: () =>
                  context.read<RecordBloc>().add(const RecordEqualsPressed()),
              onSubmit: () =>
                  context.read<RecordBloc>().add(const RecordSavePressed()),
            );
          },
        ),
      ],
    );
  }
}
