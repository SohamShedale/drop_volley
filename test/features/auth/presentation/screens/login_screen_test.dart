import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/pump_app.dart';
import '../../../../mocks/auth/mock_auth_bloc.dart';

void main() {
  late MockAuthBloc authBloc;

  setUp(() {
    authBloc = MockAuthBloc();

    when(() => authBloc.state).thenReturn(const AuthInitial());

    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());
  });

  group('LoginScreen', () {
    testWidgets('render login screen correctly', (tester) async {
      // Arrange
      await tester.pumpWidget(BlocProvider<AuthBloc>.value(value: authBloc, child: const LoginScreen().pumpApp()));

      // Assert
      expect(find.byKey(WidgetKeys.loginLogo), findsOneWidget);
      expect(find.byKey(WidgetKeys.authProviders), findsOneWidget);
      expect(find.byKey(WidgetKeys.legalFooter), findsOneWidget);
    });
  });
}
