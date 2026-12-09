import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_actions.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_fields.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/confirm_delete_dialog.dart';

class AccountFormBody extends StatefulWidget {
  const AccountFormBody({super.key});

  @override
  State<AccountFormBody> createState() => _AccountFormBodyState();
}

class _AccountFormBodyState extends State<AccountFormBody> {
  final _name = TextEditingController();
  var _applied = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _apply(AccountFormState state) {
    if (_applied || !state.prepared) {
      return;
    }
    _applied = true;
    _name.text = state.name;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountFormBloc, AccountFormState>(
      buildWhen: (previous, current) =>
          previous.prepared != current.prepared ||
          previous.name != current.name ||
          previous.icon != current.icon ||
          previous.type != current.type ||
          previous.error != current.error ||
          previous.canDelete != current.canDelete,
      builder: (context, state) {
        _apply(state);
        final languageCode = context.categoryLanguageCode;
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.l),
          children: [
            AccountFormFields(
              name: _name,
              icon: state.icon,
              type: state.type,
              error: state.error,
              onIcon: (icon) => context.read<AccountFormBloc>().add(
                AccountFormIconSelected(icon),
              ),
              onType: (type) => context.read<AccountFormBloc>().add(
                AccountFormTypeSelected(type),
              ),
            ),
            AccountFormActions(
              canDelete: state.canDelete,
              onSave: () => context.read<AccountFormBloc>().add(
                AccountFormSavePressed(
                  name: _name.text,
                  languageCode: languageCode,
                ),
              ),
              onDelete: _delete,
            ),
          ],
        );
      },
    );
  }

  Future<void> _delete() async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      context.l10n.deleteAccountMessage,
    );
    if (confirmed && mounted) {
      context.read<AccountFormBloc>().add(const AccountFormArchivePressed());
    }
  }
}
