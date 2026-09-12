import 'package:drop_volley/features/splash/presentation/bloc/splash_event.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
    on<SplashSuccess>(_onSplashSuccess);
  }

  Future<void> _onSplashStarted(SplashStarted event, Emitter<SplashState> emit) async {
    emit(const SplashLoading());

    emit(SplashNavigate());
  }

  void _onSplashSuccess(SplashSuccess event, Emitter<SplashState> emit) {
    if (state is! SplashComplete) {
      emit(const SplashComplete());
    }
  }
}
