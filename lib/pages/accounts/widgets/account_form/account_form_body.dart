import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_actions.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_fields.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/confirm_delete_dialog.dart';
import 'package:money_manager/models/account_book_kinds/account_type.dart';

class AccountFormBody extends StatefulWidget {
  final int? accountId;
  final AccountFormState state;
  final ValueChanged<String> onIcon;
  final ValueChanged<AccountType> onType;
  final ValueChanged<String> onSave;
  final VoidCallback onDelete;

  const AccountFormBody({
    required this.accountId,
    required this.state,
    required this.onIcon,
    required this.onType,
    required this.onSave,
    required this.onDelete,
    super.key,
  });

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
    final state = widget.state;
    _apply(state);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        AccountFormFields(
          name: _name,
          icon: state.icon,
          type: state.type,
          error: state.error,
          onIcon: widget.onIcon,
          onType: widget.onType,
        ),
        AccountFormActions(
          canDelete: state.canDelete,
          onSave: () => widget.onSave(_name.text),
          onDelete: _delete,
        ),
      ],
    );
  }

  Future<void> _delete() async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      context.l10n.deleteAccountMessage,
    );
    if (confirmed && mounted) {
      widget.onDelete();
    }
  }
}
