import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/splash/presentation/animation/splash_animation.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_event.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:drop_volley/features/splash/presentation/painter/aero_ball_painter.dart';
import 'package:drop_volley/features/splash/presentation/painter/championship_court_painter.dart';
import 'package:drop_volley/features/splash/presentation/widgets/wordmark.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final SplashAnimation _animation;

  @override
  void initState() {
    super.initState();

    _animation = SplashAnimation(vsync: this)..start();

    context.read<SplashBloc>().add(SplashStarted());
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is! SplashNavigate) return;

        switch (state.destination) {
          case StartupDestination.login:
            context.go(AppRoutes.login);
            break;

          case StartupDestination.home:
            context.go(AppRoutes.matches);
            break;
        }
      },
      child: Scaffold(
        backgroundColor: colors.background,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: _overlayStyle(context, colors.background),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = Size(constraints.maxWidth, constraints.maxHeight);

                return AnimatedBuilder(
                  animation: _animation.controller,
                  builder: (context, _) {
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomPaint(
                          size: size,
                          painter: ChampionshipCourtPainter(
                            courtProgress: _animation.courtProgress.value,
                            netProgress: _animation.netProgress.value,
                            glowProgress: _animation.ambientGlow.value,
                            colors: colors,
                          ),
                        ),
                        CustomPaint(
                          size: size,
                          painter: AeroBallPainter(
                            reveal: _animation.ballReveal.value,
                            travel: _animation.ballTravel.value,
                            spin: _animation.ballSpin.value,
                            seamProgress: _animation.seamTrim.value,
                            colors: colors,
                          ),
                        ),
                        Positioned(
                          left: AppSpacing.lg,
                          right: AppSpacing.lg,
                          bottom: AppSpacing.s80,
                          child: Opacity(
                            opacity: _animation.textFade.value,
                            child: Transform.translate(
                              offset: Offset(0, _animation.textTranslate.value),
                              child: Transform.scale(
                                scale: _animation.textScale.value,
                                child: const Center(child: Wordmark()),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  SystemUiOverlayStyle _overlayStyle(BuildContext context, Color background) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconBrightness = isDark ? Brightness.light : Brightness.dark;

    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: iconBrightness,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: background,
      systemNavigationBarIconBrightness: iconBrightness,
    );
  }
}
