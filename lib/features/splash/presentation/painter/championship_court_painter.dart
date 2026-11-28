import 'dart:ui' as ui;

import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Draws an architecturally accurate, 3D perspective tennis court
/// with precise baselines, sidelines, service boxes, and net tape.
final class ChampionshipCourtPainter extends CustomPainter {
  const ChampionshipCourtPainter({
    required this.courtProgress,
    required this.netProgress,
    required this.glowProgress,
    required this.colors,
  });

  final double courtProgress;
  final double netProgress;
  final double glowProgress;
  final AppColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (courtProgress <= 0.0) return;

    final centerX = size.width * 0.5;
    final courtCenterY = size.height * 0.38;

    final courtTopWidth = size.width * 0.48;
    final courtBottomWidth = size.width * 0.82;
    final courtHeight = size.height * 0.34;

    final topY = courtCenterY - (courtHeight * 0.5);
    final bottomY = courtCenterY + (courtHeight * 0.5);

    final pTopLeft = Offset(centerX - (courtTopWidth * 0.5), topY);
    final pTopRight = Offset(centerX + (courtTopWidth * 0.5), topY);
    final pBottomLeft = Offset(centerX - (courtBottomWidth * 0.5), bottomY);
    final pBottomRight = Offset(centerX + (courtBottomWidth * 0.5), bottomY);

    if (glowProgress > 0.0) {
      final glowPaint = Paint()
        ..shader = ui.Gradient.radial(
          Offset(centerX, courtCenterY),
          size.width * 0.65,
          [
            colors.primary.withValues(alpha: 0.14 * glowProgress),
            colors.primary.withValues(alpha: 0.04 * glowProgress),
            colors.background.withValues(alpha: 0),
          ],
          const [0.0, 0.45, 1.0],
        );
      canvas.drawCircle(Offset(centerX, courtCenterY), size.width * 0.65, glowPaint);
    }

    final courtFill = Path()
      ..moveTo(pTopLeft.dx, pTopLeft.dy)
      ..lineTo(pTopRight.dx, pTopRight.dy)
      ..lineTo(pBottomRight.dx, pBottomRight.dy)
      ..lineTo(pBottomLeft.dx, pBottomLeft.dy)
      ..close();

    canvas.drawPath(courtFill, Paint()..color = colors.surfaceElevated.withValues(alpha: 0.45 * courtProgress));

    final lineColor = colors.contentMuted.withValues(alpha: 0.55);
    final perimeterPaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    final singlesPaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;

    final servicePaint = Paint()
      ..color = lineColor.withValues(alpha: 0.42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;

    final perimeterPath = Path()
      ..moveTo(pTopLeft.dx, pTopLeft.dy)
      ..lineTo(pTopRight.dx, pTopRight.dy)
      ..lineTo(pBottomRight.dx, pBottomRight.dy)
      ..lineTo(pBottomLeft.dx, pBottomLeft.dy)
      ..close();

    _drawTrimmedPath(canvas, perimeterPath, courtProgress, perimeterPaint);

    if (courtProgress > 0.2) {
      final singlesSubProg = ((courtProgress - 0.2) / 0.8).clamp(0.0, 1.0);
      const insetFactor = 0.12;

      final sTopLeft = Offset.lerp(pTopLeft, pTopRight, insetFactor)!;
      final sTopRight = Offset.lerp(pTopRight, pTopLeft, insetFactor)!;
      final sBottomLeft = Offset.lerp(pBottomLeft, pBottomRight, insetFactor)!;
      final sBottomRight = Offset.lerp(pBottomRight, pBottomLeft, insetFactor)!;

      final singlesLines = Path()
        ..moveTo(sTopLeft.dx, sTopLeft.dy)
        ..lineTo(sBottomLeft.dx, sBottomLeft.dy)
        ..moveTo(sTopRight.dx, sTopRight.dy)
        ..lineTo(sBottomRight.dx, sBottomRight.dy);

      _drawTrimmedPath(canvas, singlesLines, singlesSubProg, singlesPaint);

      final servTopLeft = Offset.lerp(sTopLeft, sBottomLeft, 0.26)!;
      final servTopRight = Offset.lerp(sTopRight, sBottomRight, 0.26)!;
      final servBottomLeft = Offset.lerp(sTopLeft, sBottomLeft, 0.74)!;
      final servBottomRight = Offset.lerp(sTopRight, sBottomRight, 0.74)!;

      final serviceBoxes = Path()
        ..moveTo(servTopLeft.dx, servTopLeft.dy)
        ..lineTo(servTopRight.dx, servTopRight.dy)
        ..moveTo(servBottomLeft.dx, servBottomLeft.dy)
        ..lineTo(servBottomRight.dx, servBottomRight.dy);

      final centerServTop = Offset.lerp(servTopLeft, servTopRight, 0.5)!;
      final centerServBottom = Offset.lerp(servBottomLeft, servBottomRight, 0.5)!;
      serviceBoxes
        ..moveTo(centerServTop.dx, centerServTop.dy)
        ..lineTo(centerServBottom.dx, centerServBottom.dy);

      _drawTrimmedPath(canvas, serviceBoxes, singlesSubProg, servicePaint);

      if (netProgress > 0.0) {
        final netLeft = Offset.lerp(pTopLeft, pBottomLeft, 0.5)!;
        final netRight = Offset.lerp(pTopRight, pBottomRight, 0.5)!;
        final currentNetEnd = Offset.lerp(netLeft, netRight, netProgress)!;
        final netAlpha = (0.45 + (0.55 * netProgress)).clamp(0.0, 1.0);

        final netShadow = Paint()
          ..color = colors.contentPrimary.withValues(alpha: 0.18 * netProgress)
          ..strokeWidth = 2.5
          ..style = PaintingStyle.stroke;
        canvas.drawLine(netLeft + const Offset(0, 1.5), currentNetEnd + const Offset(0, 1.5), netShadow);

        final netPaint = Paint()
          ..color = colors.contentPrimary.withValues(alpha: netAlpha)
          ..strokeWidth = 1.8
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.square;

        canvas.drawLine(netLeft, currentNetEnd, netPaint);
      }
    }
  }

  void _drawTrimmedPath(Canvas canvas, Path path, double progress, Paint paint) {
    if (progress >= 1.0) {
      canvas.drawPath(path, paint);
      return;
    }
    for (final metric in path.computeMetrics()) {
      final extract = metric.extractPath(0.0, metric.length * progress);
      canvas.drawPath(extract, paint);
    }
  }

  @override
  bool shouldRepaint(covariant ChampionshipCourtPainter oldDelegate) {
    return oldDelegate.courtProgress != courtProgress ||
        oldDelegate.netProgress != netProgress ||
        oldDelegate.glowProgress != glowProgress ||
        oldDelegate.colors != colors;
  }
}
