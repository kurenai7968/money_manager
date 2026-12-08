import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/repositories/category_repository.dart';
import 'package:money_manager/repositories/transaction_repository.dart';
import 'package:money_manager/core/errors/last_item_exception.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final CategoryRepository _repository;
  final TransactionRepository? transactions;

  CategoriesBloc(this._repository, {this.transactions})
    : super(const CategoriesState()) {
    on<CategoriesInitialized>(_onCategoriesInitialized);
    on<CategorySavePressed>(_onCategorySavePressed);
    on<CategoryDeletePressed>(_onCategoryDeletePressed);
    on<CategoriesReorderPressed>(_onCategoriesReorderPressed);
  }

  Future<void> _onCategoriesInitialized(
    CategoriesInitialized _,
    Emitter<CategoriesState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CategoriesStatus.loading,
        error: CategoriesError.none,
      ),
    );
    try {
      final categories = await _repository.getAll();
      emit(
        state.copyWith(
          status: CategoriesStatus.success,
          categories: categories,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CategoriesStatus.failure,
          error: CategoriesError.saveFailed,
        ),
      );
    }
  }

  Future<void> _onCategorySavePressed(
    CategorySavePressed event,
    Emitter<CategoriesState> emit,
  ) async {
    if (!event.category.hasLabel) {
      emit(
        state.copyWith(
          status: CategoriesStatus.failure,
          error: CategoriesError.nameRequired,
        ),
      );
      return;
    }
    try {
      await _repository.save(event.category);
      final categories = await _repository.getAll();
      emit(
        state.copyWith(
          status: CategoriesStatus.success,
          categories: categories,
          error: CategoriesError.none,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CategoriesStatus.failure,
          error: CategoriesError.saveFailed,
        ),
      );
    }
  }

  Future<void> _onCategoryDeletePressed(
    CategoryDeletePressed event,
    Emitter<CategoriesState> emit,
  ) async {
    try {
      final categories = await _repository.getAll();
      CategoryModel? existing;
      for (final category in categories) {
        if (category.id == event.id) {
          existing = category;
          break;
        }
      }
      if (existing == null) {
        emit(
          state.copyWith(
            status: CategoriesStatus.success,
            categories: categories,
            error: CategoriesError.none,
          ),
        );
        return;
      }
      final activeCount = categories
          .where((category) => !category.isDelete)
          .length;
      if (categories.length <= 1 || (!existing.isDelete && activeCount <= 1)) {
        emit(
          state.copyWith(
            status: CategoriesStatus.failure,
            categories: categories,
            error: CategoriesError.lastRemaining,
          ),
        );
        return;
      }
      final source = transactions;
      final used = source == null ? 0 : await source.countForCategory(event.id);
      if (used > 0) {
        await _repository.save(existing.copyWith(isDelete: true));
      } else {
        await _repository.delete(event.id);
      }
      final loaded = await _repository.getAll();
      emit(
        state.copyWith(
          status: CategoriesStatus.success,
          categories: loaded,
          error: CategoriesError.none,
        ),
      );
    } on LastItemException {
      final categories = await _repository.getAll();
      emit(
        state.copyWith(
          status: CategoriesStatus.failure,
          categories: categories,
          error: CategoriesError.lastRemaining,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CategoriesStatus.failure,
          error: CategoriesError.saveFailed,
        ),
      );
    }
  }

  Future<void> _onCategoriesReorderPressed(
    CategoriesReorderPressed event,
    Emitter<CategoriesState> emit,
  ) async {
    try {
      await _repository.reorder(event.ids);
      final categories = await _repository.getAll();
      emit(
        state.copyWith(
          status: CategoriesStatus.success,
          categories: categories,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CategoriesStatus.failure,
          error: CategoriesError.saveFailed,
        ),
      );
    }
  }
}
