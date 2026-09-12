import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final class AppPage {
  AppPage._();

  static CustomTransitionPage<T> fade<T>({required LocalKey key, required Widget child}) {
    return CustomTransitionPage<T>(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Curve for page entering
        final enterCurve = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        // Curve for page exiting when another page pushes on top
        final exitCurve = CurvedAnimation(
          parent: secondaryAnimation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        final scale = Tween<double>(begin: 0.97, end: 1.0).animate(enterCurve);

        return FadeTransition(
          // Fade in entering page
          opacity: enterCurve,
          child: FadeTransition(
            // Fade out exiting page
            opacity: Tween<double>(begin: 1.0, end: 0.0).animate(exitCurve),
            child: ScaleTransition(scale: scale, child: child),
          ),
        );
      },
    );
  }
}
