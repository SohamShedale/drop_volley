import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

const _pitch = 0.48;
const _roll = 0.35;
const _sampleCount = 360;
const _seamDepth = 0.42;

/// Renders a precision-engineered tennis ball with true 3D spherical
/// seam kinematics (Seam Baseball/Tennis Curve geometry) mapped with variable
/// line-weight perspective foreshortening and volumetric felt rendering.
class AeroBallPainter extends CustomPainter {
  const AeroBallPainter({
    required this.reveal,
    required this.travel,
    required this.spin,
    required this.seamProgress,
    required this.colors,
  });

  final double reveal;
  final double travel;
  final double spin;
  final double seamProgress;
  final AppColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (reveal <= 0.0) return;

    final centerX = size.width * 0.5;

    // Trajectory coordinates: aerodynamic drop into center court
    final startY = size.height * 0.31;
    final endY = size.height * 0.372;
    final currentY = ui.lerpDouble(startY, endY, travel)!;

    final baseRadius = size.width * 0.105;
    final radius = baseRadius * reveal;
    final ballCenter = Offset(centerX, currentY);

    final isLightSurface = colors.background.computeLuminance() > 0.5;
    final shadowStrength = isLightSurface ? 0.2 : 0.4;

    final shadowDropDistance = (endY - currentY).abs();
    final shadowProximity = (1.0 - (shadowDropDistance / 40.0)).clamp(0.0, 1.0);

    final shadowRadiusX = radius * (1.25 + (0.30 * (1.0 - shadowProximity)));
    final shadowRadiusY = radius * 0.32 * (0.8 + (0.4 * (1.0 - shadowProximity)));
    final shadowY = endY + radius + 14.0;

    final shadowPaint = Paint()
      ..shader = ui.Gradient.radial(
        Offset(centerX, shadowY),
        shadowRadiusX,
        [
          colors.contentPrimary.withValues(alpha: shadowStrength * shadowProximity * reveal),
          colors.contentPrimary.withValues(alpha: shadowStrength * 0.3 * shadowProximity * reveal),
          colors.background.withValues(alpha: 0),
        ],
        const [0.0, 0.45, 1.0],
      );

    canvas.drawOval(
      Rect.fromCenter(center: Offset(centerX, shadowY), width: shadowRadiusX * 2, height: shadowRadiusY * 2),
      shadowPaint,
    );

    // Subtle compression when impacting apex
    final squash = 1.0 - (0.04 * math.sin(travel * math.pi));
    final ballRect = Rect.fromCenter(center: ballCenter, width: radius * 2, height: (radius * 2) * squash);

    // 2. Realistic 3D Felt Sphere Lighting
    final lightOffset = Offset(ballCenter.dx - (radius * 0.36), ballCenter.dy - (radius * 0.42));

    final sphereClip = Path()..addOval(ballRect);
    canvas.save();
    canvas.clipPath(sphereClip);

    final highlight = Color.lerp(
      colors.primary,
      isLightSurface ? colors.surfaceElevated : colors.contentPrimary,
      isLightSurface ? 0.55 : 0.32,
    )!;
    final occluded = Color.lerp(
      colors.primary,
      isLightSurface ? colors.contentPrimary : colors.background,
      isLightSurface ? 0.4 : 0.62,
    )!;

    final feltBasePaint = Paint()
      ..color = colors.primary
      ..isAntiAlias = true;
    canvas.drawOval(ballRect, feltBasePaint);

    final volumetricShader = Paint()
      ..shader = ui.Gradient.radial(
        lightOffset,
        radius * 1.62,
        [highlight, colors.primary, Color.lerp(colors.primary, occluded, 0.5)!, occluded],
        const [0.0, 0.28, 0.68, 1.0],
      );
    canvas.drawOval(ballRect, volumetricShader);

    final rimBounceShader = Paint()
      ..shader = ui.Gradient.radial(
        Offset(ballCenter.dx + (radius * 0.45), ballCenter.dy + (radius * 0.45)),
        radius * 1.3,
        [colors.background.withValues(alpha: 0), colors.primary.withValues(alpha: 0.22 * reveal)],
        const [0.65, 1.0],
      );
    canvas.drawOval(ballRect, rimBounceShader);

    // 3. True 3D Spherical Mathematical Tennis Seams
    _drawBallSeams(
      canvas: canvas,
      center: ballCenter,
      radius: radius,
      spinProgress: spin,
      seamProgress: seamProgress,
      squash: squash,
    );

    final rimBorder = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = colors.contentPrimary.withValues(alpha: isLightSurface ? 0.16 : 0.28);
    canvas.drawOval(ballRect, rimBorder);

    canvas.restore();
  }

  /// Calculates the mathematically authentic 3D closed space-curve
  /// of a real two-piece tennis ball felt seam (spherical clelia/baseball curve)
  /// and projects it onto the 2D canvas with depth-buffered perspective foreshortening.
  void _drawBallSeams({
    required Canvas canvas,
    required Offset center,
    required double radius,
    required double spinProgress,
    required double seamProgress,
    required double squash,
  }) {
    if (seamProgress <= 0.0) return;

    // Dynamic yaw spin driven by the animation cont_roller
    final double yaw = spinProgress * math.pi * 1.6;

    final cosP = math.cos(_pitch);
    final sinP = math.sin(_pitch);
    final cosY = math.cos(yaw);
    final sinY = math.sin(yaw);
    final cosR = math.cos(_roll);
    final sinR = math.sin(_roll);

    final int visibleMax = (_sampleCount * seamProgress).round();
    if (visibleMax < 2) return;

    final baseStrokeWidth = radius * 0.076;

    final isLightSurface = colors.background.computeLuminance() > 0.5;

    final seamTrenchPaint = Paint()
      ..color = colors.contentPrimary.withValues(alpha: isLightSurface ? 0.28 : 0.4)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final seamCorePaint = Paint()
      ..color = isLightSurface ? colors.surfaceElevated : colors.contentPrimary
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    for (int i = 0; i < visibleMax - 1; i++) {
      final t1 = (i / _sampleCount) * (math.pi * 2);
      final t2 = ((i + 1) / _sampleCount) * (math.pi * 2);

      // Spherical coordinate formulation for a true closed baseball/tennis seam
      final phi1 = math.pi / 2 - (math.pi / 2 - _seamDepth) * math.cos(2 * t1);
      final theta1 = t1 + _seamDepth * math.sin(4 * t1);

      final phi2 = math.pi / 2 - (math.pi / 2 - _seamDepth) * math.cos(2 * t2);
      final theta2 = t2 + _seamDepth * math.sin(4 * t2);

      // Unit sphere Cartesian coordinates (X, Y, Z)
      final x1 = math.sin(phi1) * math.cos(theta1);
      final y1 = math.cos(phi1);
      final z1 = math.sin(phi1) * math.sin(theta1);

      final x2 = math.sin(phi2) * math.cos(theta2);
      final y2 = math.cos(phi2);
      final z2 = math.sin(phi2) * math.sin(theta2);

      // 3D Rotation Matrix: Yaw (Y) -> _pitch (X) -> _roll (Z)
      // Point 1
      final xY1 = x1 * cosY + z1 * sinY;
      final yY1 = y1;
      final zY1 = -x1 * sinY + z1 * cosY;

      final xP1 = xY1;
      final yP1 = yY1 * cosP - zY1 * sinP;
      final zP1 = yY1 * sinP + zY1 * cosP;

      final rotX1 = xP1 * cosR - yP1 * sinR;
      final rotY1 = xP1 * sinR + yP1 * cosR;
      final rotZ1 = zP1;

      // Point 2
      final xY2 = x2 * cosY + z2 * sinY;
      final yY2 = y2;
      final zY2 = -x2 * sinY + z2 * cosY;

      final xP2 = xY2;
      final yP2 = yY2 * cosP - zY2 * sinP;
      final zP2 = yY2 * sinP + zY2 * cosP;

      final rotX2 = xP2 * cosR - yP2 * sinR;
      final rotY2 = xP2 * sinR + yP2 * cosR;
      final rotZ2 = zP2;

      // Backface culling: cull points on the occluded rear hemisphere
      final avgZ = (rotZ1 + rotZ2) * 0.5;
      if (avgZ < -0.06) continue;

      // Organic perspective foreshortening (seams thin toward spherical limbs)
      final depthFactor = (avgZ + 0.1).clamp(0.25, 1.0);
      final strokeW = baseStrokeWidth * depthFactor;

      final p1 = Offset(center.dx + (rotX1 * radius), center.dy + (rotY1 * radius * squash));
      final p2 = Offset(center.dx + (rotX2 * radius), center.dy + (rotY2 * radius * squash));

      // Inset seam groove shadow
      seamTrenchPaint.strokeWidth = strokeW * 1.35;
      canvas.drawLine(p1 + const Offset(0.7, 1.1), p2 + const Offset(0.7, 1.1), seamTrenchPaint);

      // Crisp vulcanized rubber seam
      seamCorePaint.strokeWidth = strokeW;
      canvas.drawLine(p1, p2, seamCorePaint);
    }
  }

  @override
  bool shouldRepaint(covariant AeroBallPainter oldDelegate) {
    return oldDelegate.reveal != reveal ||
        oldDelegate.travel != travel ||
        oldDelegate.spin != spin ||
        oldDelegate.seamProgress != seamProgress ||
        oldDelegate.colors != colors;
  }
}
