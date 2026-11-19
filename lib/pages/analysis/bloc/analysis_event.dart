part of 'analysis_bloc.dart';

sealed class AnalysisEvent extends Equatable {
  const AnalysisEvent();

  @override
  List<Object?> get props => [];
}

class AnalysisInitialized extends AnalysisEvent {
  const AnalysisInitialized();
}

class AnalysisKindSelected extends AnalysisEvent {
  final CategoryKind kind;

  const AnalysisKindSelected(this.kind);

  @override
  List<Object?> get props => [kind];
}
