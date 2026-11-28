import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';
import 'package:drop_volley/features/guide/domain/entities/question_entity.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:drop_volley/features/guide/prsentation/screens/guide_screen.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/guide_list_shimmer.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/video_widget.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockGuideBloc extends MockBloc<GuideEvent, GuideState> implements GuideBloc {}

void main() {
  late MockGuideBloc mockGuideBloc;

  const testQuestion = QuestionEntity(
    id: '1',
    question: 'What is a break point?',
    explanation: 'A break point occurs when the receiving player is one point away from winning the game.',
    example: 'Score 30-40 on opponent serve.',
    category: GuideCategory.scoring,
    youtubeVideoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
  );

  const testGuide = GuideEntity(questions: [testQuestion]);

  setUp(() {
    mockGuideBloc = MockGuideBloc();
  });

  Widget buildTestWidget({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocProvider<GuideBloc>.value(
          value: mockGuideBloc,
          child: MaterialApp(
            locale: const Locale('en'),
            theme: AppTheme.light(),
            supportedLocales: AppLocale.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: child,
          ),
        ),
      ),
    );
  }

  group('YouTube thumbnail URL generation', () {
    test('returns hqdefault for phone and maxresdefault for tablet', () {
      expect(AppConstants.youtubeVideoThumbnail('dQw4w9WgXcQ'), 'https://img.youtube.com/vi/dQw4w9WgXcQ/hqdefault.jpg');
      expect(
        AppConstants.youtubeVideoThumbnail('dQw4w9WgXcQ', isTablet: false),
        'https://img.youtube.com/vi/dQw4w9WgXcQ/hqdefault.jpg',
      );
      expect(
        AppConstants.youtubeVideoThumbnail('dQw4w9WgXcQ', isTablet: true),
        'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
      );
    });
  });

  group('GuideScreen responsive layout', () {
    testWidgets('renders on phone with hqdefault thumbnail URL', (tester) async {
      when(() => mockGuideBloc.state).thenReturn(const FetchedGuide(guide: testGuide));

      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: phoneSize, child: const GuideScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Guide'), findsOneWidget);
      expect(find.text('What is a break point?'), findsOneWidget);

      // Expand the tile to reveal the video widget
      await tester.tap(find.text('What is a break point?'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final videoWidget = tester.widget<VideoWidget>(find.byType(VideoWidget));
      expect(videoWidget.thumbnailUrl, 'https://img.youtube.com/vi/dQw4w9WgXcQ/hqdefault.jpg');
    });

    testWidgets('renders on tablet with maxresdefault thumbnail URL', (tester) async {
      when(() => mockGuideBloc.state).thenReturn(const FetchedGuide(guide: testGuide));

      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const GuideScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Guide'), findsOneWidget);
      expect(find.text('What is a break point?'), findsOneWidget);

      // Expand the tile to reveal the video widget
      await tester.tap(find.text('What is a break point?'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final videoWidget = tester.widget<VideoWidget>(find.byType(VideoWidget));
      expect(videoWidget.thumbnailUrl, 'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg');
    });

    testWidgets('renders shimmer on tablet in loading state', (tester) async {
      when(() => mockGuideBloc.state).thenReturn(const LoadingGuide());

      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const GuideScreen()));
      await tester.pump();

      expect(find.byType(GuideListShimmer), findsOneWidget);
    });
  });
}
