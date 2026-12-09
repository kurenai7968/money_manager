import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/pages/categories/bloc/categories_bloc.dart';
import 'package:money_manager/pages/categories/widgets/category_form/category_form_actions.dart';
import 'package:money_manager/pages/categories/widgets/category_form/category_form_draft.dart';
import 'package:money_manager/pages/categories/widgets/category_form/category_form_fields.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/confirm_delete_dialog.dart';

class CategoryFormBody extends StatefulWidget {
  final int? categoryId;
  final CategoryKind initialKind;

  const CategoryFormBody({
    this.categoryId,
    this.initialKind = CategoryKind.expense,
    super.key,
  });

  @override
  State<CategoryFormBody> createState() => _CategoryFormBodyState();
}

class _CategoryFormBodyState extends State<CategoryFormBody> {
  late final CategoryFormDraft _draft = CategoryFormDraft(
    categoryId: widget.categoryId,
    initialKind: widget.initialKind,
  );

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoriesBloc, CategoriesState>(
      listenWhen: (previous, current) =>
          previous.status != current.status || previous.error != current.error,
      listener: (context, state) {
        if (!_draft.waiting) {
          return;
        }
        if (state.status == CategoriesStatus.success &&
            state.error == CategoriesError.none) {
          context.pop();
        } else if (state.error == CategoriesError.nameRequired) {
          setState(() => _draft.error = context.l10n.nameRequired);
          _draft.waiting = false;
        } else if (state.error == CategoriesError.lastRemaining) {
          setState(() => _draft.error = context.l10n.keepOne);
          _draft.waiting = false;
        }
      },
      buildWhen: (previous, current) =>
          previous.status != current.status ||
          previous.categories != current.categories,
      builder: (context, state) {
        _draft.apply(
          state,
          (category) => category.labelFor(context.categoryLanguageCode),
        );
        final editing = widget.categoryId != null;
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.l),
          children: [
            CategoryFormFields(
              name: _draft.name,
              editing: editing,
              type: _draft.type,
              icon: _draft.icon,
              error: _draft.error,
              onType: (type) {
                final categories = context
                    .read<CategoriesBloc>()
                    .state
                    .categories;
                setState(() => _draft.selectType(categories, type));
              },
              onIcon: (icon) => setState(() => _draft.selectIcon(icon)),
            ),
            CategoryFormActions(
              canDelete: editing && state.active.length > 1,
              onSave: _save,
              onDelete: _delete,
            ),
          ],
        );
      },
    );
  }

  void _save() {
    final model = _draft.modelToSave(context.l10n);
    if (model == null) {
      setState(() {});
      return;
    }
    _draft.waiting = true;
    context.read<CategoriesBloc>().add(CategorySavePressed(model));
  }

  Future<void> _delete() async {
    final id = widget.categoryId;
    if (id == null) {
      return;
    }
    final confirmed = await showConfirmDeleteDialog(
      context,
      context.l10n.deleteCategoryMessage,
    );
    if (!confirmed || !mounted) {
      return;
    }
    _draft.waiting = true;
    context.read<CategoriesBloc>().add(CategoryDeletePressed(id));
  }
}
