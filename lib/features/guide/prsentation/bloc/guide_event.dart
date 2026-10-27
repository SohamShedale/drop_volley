part of 'guide_bloc.dart';

sealed class GuideEvent extends Equatable {
  const GuideEvent();

  @override
  List<Object> get props => [];
}

final class FetchTennisGuide extends GuideEvent {}

final class FilterGuideByCategory extends GuideEvent {
  const FilterGuideByCategory({required this.category});

  // null means All is selected.
  final GuideCategory? category;

  @override
  List<Object> get props => [?category];
}
