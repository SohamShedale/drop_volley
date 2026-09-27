part of 'live_cubit.dart';

class LiveState extends Equatable {
  const LiveState({this.isLive = false});

  final bool isLive;

  LiveState copyWith({bool? isLive}) {
    return LiveState(isLive: isLive ?? this.isLive);
  }

  @override
  List<Object> get props => [isLive];
}
