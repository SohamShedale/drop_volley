import 'package:material_ui/material_ui.dart';

final class SplashAnimation {
  SplashAnimation({required TickerProvider vsync})
    : controller = AnimationController(vsync: vsync, duration: const Duration(milliseconds: 3000)) {
    courtProgress = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.00, 0.40, curve: Curves.easeOutCubic),
    );

    netProgress = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.22, 0.48, curve: Curves.easeInOutCubic),
    );

    ambientGlow = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.10, 0.85, curve: Curves.easeInOut),
    );

    seamTrim = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.35, 0.70, curve: Curves.easeInOutQuart),
    );

    ballReveal = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.38, 0.58, curve: Curves.easeOutBack),
    );

    ballTravel = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.42, 0.78, curve: Curves.easeOutCubic),
    );

    ballSpin = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.38, 0.90, curve: Curves.easeOutCubic),
    );

    textFade = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.58, 0.85, curve: Curves.easeOut),
    );

    textTranslate = Tween<double>(begin: 28, end: 0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.58, 0.88, curve: Curves.easeOutCubic),
      ),
    );

    textScale = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.58, 0.92, curve: Curves.easeOutQuad),
      ),
    );
  }

  final AnimationController controller;

  late final Animation<double> courtProgress;
  late final Animation<double> netProgress;
  late final Animation<double> ambientGlow;

  late final Animation<double> seamTrim;

  late final Animation<double> ballReveal;
  late final Animation<double> ballTravel;
  late final Animation<double> ballSpin;

  late final Animation<double> textFade;
  late final Animation<double> textTranslate;
  late final Animation<double> textScale;

  void start() => controller.forward();

  void dispose() => controller.dispose();
}
