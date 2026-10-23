part of 'guide_bloc.dart';

sealed class GuideEvent extends Equatable {
  const GuideEvent();

  @override
  List<Object> get props => [];
}

final class FetchTennisGuide extends GuideEvent {}
