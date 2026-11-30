import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/widgets/record_app_bar/record_app_bar.dart';
import 'package:money_manager/pages/record/widgets/record_app_bar/record_type_bar.dart';

class RecordBar extends StatelessWidget implements PreferredSizeWidget {
  final Locale locale;
  final FirstDayOfWeek firstDayOfWeek;

  const RecordBar({
    required this.locale,
    required this.firstDayOfWeek,
    super.key,
  });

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
