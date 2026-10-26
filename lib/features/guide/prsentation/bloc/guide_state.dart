part of 'guide_bloc.dart';

sealed class GuideState extends Equatable {
  const GuideState();

  @override
  List<Object> get props => [];
}

final class GuideInitial extends GuideState {}

final class LoadingGuide extends GuideState {
  const LoadingGuide();
}

final class FetchedGuide extends GuideState {
  const FetchedGuide({required this.guide, this.selectedCategory});

  final GuideEntity guide;

  // null means All is selected.
  final GuideCategory? selectedCategory;

  List<QuestionEntity> get filteredQuestions {
    if (selectedCategory == null) {
      return guide.questions;
    }

    return guide.questions.where((question) => question.category == selectedCategory).toList();
  }

  @override
  List<Object> get props => [guide, ?selectedCategory];
}

final class FetchedGuideFailure extends GuideState {
  const FetchedGuideFailure({required this.failure});

  final Failure failure;
  @override
  List<Object> get props => [failure];
}
