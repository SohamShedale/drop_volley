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
  const FetchedGuide({required this.guide});

  final GuideEntity guide;

  @override
  List<Object> get props => [guide];
}

final class FetchedGuideFailure extends GuideState {
  const FetchedGuideFailure({required this.failure});

  final Failure failure;
  @override
  List<Object> get props => [failure];
}
