import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

/// Animated infinity icon with circulating glow effect
class AnimatedInfinityIcon extends StatefulWidget {
  final double size;
  
  const AnimatedInfinityIcon({
    super.key,
    this.size = 48,
  });

  @override
  State<AnimatedInfinityIcon> createState() => _AnimatedInfinityIconState();
}

class _AnimatedInfinityIconState extends State<AnimatedInfinityIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: InfinityGlowPainter(
              progress: _controller.value,
            ),
          );
        },
      ),
    );
  }
}

/// Custom painter for infinity symbol with circulating glow
class InfinityGlowPainter extends CustomPainter {
  final double progress;

  InfinityGlowPainter({
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final scale = size.width / 100; // Responsive scaling
    
    // Create the infinity path
    final infinityPath = _createInfinityPath(center, scale);
    
    // Draw the infinity symbol with gradient
    final infinityPaint = Paint()
      ..shader = AppColors.primaryGradient.createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5 * scale
      ..strokeCap = StrokeCap.round;
    
    canvas.drawPath(infinityPath, infinityPaint);
    
    // Calculate glow position along the infinity path
    final pathMetrics = infinityPath.computeMetrics().toList();
    if (pathMetrics.isEmpty) return;
    
    final pathMetric = pathMetrics.first;
    final pathLength = pathMetric.length;
    final currentDistance = pathLength * progress;
    
    final tangent = pathMetric.getTangentForOffset(currentDistance);
    if (tangent == null) return;
    
    final glowPosition = tangent.position;
    
    // Draw bright main glow
    _drawGlow(canvas, glowPosition, 8 * scale, AppColors.primaryPurple, 1.0);
    
    // Draw trailing glows (fade effect)
    for (int i = 1; i <= 8; i++) {
      final trailDistance = (currentDistance - (pathLength * 0.015 * i)) % pathLength;
      final trailTangent = pathMetric.getTangentForOffset(trailDistance);
      if (trailTangent != null) {
        final opacity = 1.0 - (i * 0.11);
        final trailSize = 7 * scale * (1.0 - i * 0.08);
        _drawGlow(
          canvas,
          trailTangent.position,
          trailSize,
          i % 2 == 0 ? AppColors.primaryPurple : AppColors.primaryPink,
          opacity,
        );
      }
    }
  }

  Path _createInfinityPath(Offset center, double scale) {
    final path = Path();
    
    // Create smooth infinity symbol using parametric equations
    // Lemniscate of Bernoulli: r² = a² * cos(2θ)
    final steps = 300; // More steps for smoother path
    final a = 22 * scale; // Size of the infinity loops
    
    for (int i = 0; i <= steps; i++) {
      final t = (i / steps) * 2 * math.pi;
      
      // Parametric equations for infinity symbol
      final denominator = 1 + math.pow(math.sin(t), 2);
      final x = center.dx + (a * math.cos(t) / denominator);
      final y = center.dy + (a * math.sin(t) * math.cos(t) / denominator);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    
    path.close();
    return path;
  }

  void _drawGlow(Canvas canvas, Offset position, double radius, Color color, double opacity) {
    // Outer soft glow (largest)
    final outerGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.5 * opacity),
          color.withOpacity(0.25 * opacity),
          color.withOpacity(0.1 * opacity),
          Colors.transparent,
        ],
        stops: const [0.0, 0.4, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: position, radius: radius * 2.5));
    
    canvas.drawCircle(position, radius * 2.5, outerGlowPaint);
    
    // Middle glow
    final middleGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.8 * opacity),
          color.withOpacity(0.5 * opacity),
          color.withOpacity(0.2 * opacity),
          Colors.transparent,
        ],
        stops: const [0.0, 0.4, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: position, radius: radius * 1.5));
    
    canvas.drawCircle(position, radius * 1.5, middleGlowPaint);
    
    // Bright core
    final corePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.95 * opacity),
          color.withOpacity(0.8 * opacity),
          color.withOpacity(0.3 * opacity),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: position, radius: radius));
    
    canvas.drawCircle(position, radius, corePaint);
  }

  @override
  bool shouldRepaint(InfinityGlowPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
