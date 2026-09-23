import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';

class MockAuthBloc extends MockBloc<AuthEvent, AuthState> implements AuthBloc {}
