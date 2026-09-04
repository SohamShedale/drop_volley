import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_event.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _verticalLine;
  late final Animation<double> _horizontalLine;
  late final Animation<double> _textOpacity;
  late final Animation<double> _textOffset;
  late final Animation<double> _textScale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();

    _verticalLine = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOutCubic),
    );

    _horizontalLine = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 0.65, curve: Curves.easeOutCubic),
    );

    _textOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1.0, curve: Curves.easeOut),
    );

    _textOffset = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.55, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _textScale = Tween<double>(begin: .96, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.55, 1.0, curve: Curves.easeOutBack),
      ),
    );

    context.read<SplashBloc>().add(SplashStarted());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashNavigate) {
          switch (state.destination) {
            case StartupDestination.login:
              // context.go(AppRoutes.login);
              break;

            case StartupDestination.home:
              context.go(AppRoutes.matches);
              break;
          }
        }
      },
      child: Scaffold(
        backgroundColor: colors.background,
        body: Center(
          child: SizedBox(
            width: 320,
            height: 220,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Vertical court line
                    Positioned(
                      top: 20,
                      child: Container(
                        width: 2,
                        height: 110 * _verticalLine.value,
                        decoration: BoxDecoration(
                          color: colors.primary.withOpacity(.9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    // Horizontal court line
                    Positioned(
                      top: 75,
                      child: Container(
                        width: 220 * _horizontalLine.value,
                        height: 2,
                        decoration: BoxDecoration(
                          color: colors.primary.withOpacity(.9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 18,
                      child: Opacity(
                        opacity: _textOpacity.value,
                        child: Transform.translate(
                          offset: Offset(0, _textOffset.value),
                          child: Transform.scale(
                            scale: _textScale.value,
                            child: Text(
                              'DropVolley',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                                color: colors.background,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
