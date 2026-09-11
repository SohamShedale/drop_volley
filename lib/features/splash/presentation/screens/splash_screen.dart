import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/splash/presentation/animation/splash_animation.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_event.dart';
import 'package:drop_volley/features/splash/presentation/painter/aero_ball_painter.dart';
import 'package:drop_volley/features/splash/presentation/painter/championship_court_painter.dart';
import 'package:drop_volley/features/splash/presentation/widgets/wordmark.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final SplashAnimation _animation;
  SplashBloc? _splashBloc;

  @override
  void initState() {
    super.initState();

    _animation = SplashAnimation(vsync: this);
    _animation.controller.addStatusListener(_handleAnimationStatus);
    _animation.start();

    context.read<SplashBloc>().add(SplashStarted());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _splashBloc = context.read<SplashBloc>();
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      final bloc = _splashBloc;
      if (bloc != null && !bloc.isClosed) {
        bloc.add(const SplashSuccess());
      }
    }
  }

  @override
  void dispose() {
    _animation.controller.removeStatusListener(_handleAnimationStatus);
    _animation.controller.stop();
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // NO BlocListener here! GoRouter handles the transition.
    return Scaffold(
      backgroundColor: colors.background,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: _overlayStyle(context, colors.background),
        child: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _animation.controller,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: ChampionshipCourtPainter(
                        courtProgress: _animation.courtProgress.value,
                        netProgress: _animation.netProgress.value,
                        glowProgress: _animation.ambientGlow.value,
                        colors: colors,
                      ),
                      foregroundPainter: AeroBallPainter(
                        reveal: _animation.ballReveal.value,
                        travel: _animation.ballTravel.value,
                        spin: _animation.ballSpin.value,
                        seamProgress: _animation.seamTrim.value,
                        colors: colors,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: AppSpacing.lg,
                right: AppSpacing.lg,
                bottom: AppSpacing.s80,
                child: AnimatedBuilder(
                  animation: _animation.controller,
                  child: const Center(child: Wordmark()),
                  builder: (context, child) {
                    return Opacity(
                      opacity: _animation.textFade.value.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, _animation.textTranslate.value),
                        child: Transform.scale(scale: _animation.textScale.value, child: child),
                      ),
                    );
                  },
                ),
              ),
            ],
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
