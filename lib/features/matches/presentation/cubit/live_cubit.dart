import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'live_state.dart';

class LiveCubit extends Cubit<LiveState> {
  LiveCubit() : super(LiveState(isLive: false));

  void setLiveStatus(bool status) {
    emit(state.copyWith(isLive: status));
  }
}
