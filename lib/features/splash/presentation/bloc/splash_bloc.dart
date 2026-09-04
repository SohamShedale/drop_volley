import 'package:drop_volley/features/splash/domain/usecases/initialize_app_usecase.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_event.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(this._initializeApp) : super(SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
  }

  final InitializeAppUsecase _initializeApp;

  Future<void> _onSplashStarted(SplashStarted event, Emitter<SplashState> emit) async {
    emit(SplashLoading());

    final destination = await _initializeApp();

    emit(SplashNavigate(destination));
  }
}
