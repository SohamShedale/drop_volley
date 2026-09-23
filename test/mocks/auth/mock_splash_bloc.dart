import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_event.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';

class MockSplashBloc extends MockBloc<SplashEvent, SplashState> implements SplashBloc {}
