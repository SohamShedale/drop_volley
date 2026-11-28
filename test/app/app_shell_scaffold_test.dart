import 'package:drop_volley/app/app_shell_scaffold.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class FakeNavigationShell extends StatefulWidget implements StatefulNavigationShell {
  const FakeNavigationShell({super.key, this.currentIndex = 0});

  @override
  final int currentIndex;

  @override
  State<FakeNavigationShell> createState() => _FakeNavigationShellState();

  @override
  void goBranch(int index, {bool initialLocation = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNavigationShellState extends State<FakeNavigationShell> {
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

void main() {
  late FakeNavigationShell fakeShell;

  setUp(() {
    fakeShell = const FakeNavigationShell();
  });

  Widget buildScaffold({required Size screenSize}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          locale: const Locale('en'),
          theme: AppTheme.light(),
          supportedLocales: AppLocale.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: AppShellScaffold(navigationShell: fakeShell),
        ),
      ),
    );
  }

  testWidgets('renders phone bottom navigation bar with phone dimensions and icon sizes', (tester) async {
    const phoneSize = Size(393, 852);
    tester.view.physicalSize = phoneSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(buildScaffold(screenSize: phoneSize));
    await tester.pumpAndSettle();

    final navBarFinder = find.byType(NavigationBar);
    final navBar = tester.widget<NavigationBar>(navBarFinder);
    expect(navBar.height, inInclusiveRange(68.0, 74.0));

    // Must be positioned at the bottom of the screen, not vertical center
    expect(tester.getBottomLeft(navBarFinder).dy, 852.0);

    final tennisIcon = tester.widget<Icon>(find.byIcon(AppIcons.sportsTennis));
    expect(tennisIcon.size, 24.0);

    // On phone, no unnecessary ConstrainedBox wrapper is used
    expect(find.ancestor(of: navBarFinder, matching: find.byType(ConstrainedBox)), findsNothing);
  });

  testWidgets('renders tablet bottom navigation bar with tablet dimensions and constrained width at bottom', (
    tester,
  ) async {
    const tabletSize = Size(820, 1180);
    tester.view.physicalSize = tabletSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(buildScaffold(screenSize: tabletSize));
    await tester.pumpAndSettle();

    final navBarFinder = find.byType(NavigationBar);
    final navBar = tester.widget<NavigationBar>(navBarFinder);
    expect(navBar.height, AppSpacing.s76.unscaled);

    // Must be positioned strictly at the bottom of the screen, not vertical center
    expect(tester.getBottomLeft(navBarFinder).dy, 1180.0);

    final tennisIcon = tester.widget<Icon>(find.byIcon(AppIcons.sportsTennis));
    expect(tennisIcon.size, AppSpacing.s28.unscaled);

    final constrainedBox = tester.widget<ConstrainedBox>(
      find.ancestor(of: navBarFinder, matching: find.byType(ConstrainedBox)).first,
    );
    expect(constrainedBox.constraints.maxWidth, 640.0);
  });
}
