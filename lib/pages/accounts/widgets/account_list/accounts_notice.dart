import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/bloc/accounts_bloc.dart';

class AccountsNotice extends StatelessWidget {
  final Widget child;

  const AccountsNotice({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AccountsBloc, AccountsState>(
      listener: (context, state) {
        if (state.error == AccountsError.archiveBlocked) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(context.l10n.archiveBlocked)),
            );
        }
      },
      child: child,
    );
  }
}
