part of 'analysis_bloc.dart';

enum AnalysisStatus { initial, loading, success, failure }

class AnalysisState extends Equatable {
  final AnalysisStatus status;
  final CategoryKind kind;
  final AnalysisRollup rollup;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;

  const AnalysisState({
    required this.rollup,
    this.status = AnalysisStatus.initial,
    this.kind = CategoryKind.expense,
    this.categories = const [],
    this.accounts = const [],
  });

  AnalysisState copyWith({
    AnalysisStatus? status,
    CategoryKind? kind,
    AnalysisRollup? rollup,
    List<CategoryModel>? categories,
    List<AccountModel>? accounts,
  }) {
    return AnalysisState(
      status: status ?? this.status,
      kind: kind ?? this.kind,
      rollup: rollup ?? this.rollup,
      categories: categories ?? this.categories,
      accounts: accounts ?? this.accounts,
    );
  }

  @override
  List<Object?> get props => [status, kind, rollup, categories, accounts];
}
