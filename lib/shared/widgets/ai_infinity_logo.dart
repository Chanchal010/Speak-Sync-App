import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

/// AI infinity logo widget with audio wave animation (matching UI reference)
class AIInfinityLogo extends StatefulWidget {
  final double size;
  final bool animate;

  const AIInfinityLogo({
    super.key,
    this.size = 120,
    this.animate = true,
  });

  @override
  State<AIInfinityLogo> createState() => _AIInfinityLogoState();
}

class _AIInfinityLogoState extends State<AIInfinityLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    if (widget.animate) {
      _controller.repeat();
    }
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
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glowing circle background
          Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primaryPurple.withOpacity(0.3),
                  AppColors.primaryPink.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          
          // Animated pulse effect
          if (widget.animate)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: widget.size * (0.7 + _controller.value * 0.3),
                  height: widget.size * (0.7 + _controller.value * 0.3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryPurple.withOpacity(
                        0.3 * (1 - _controller.value),
                      ),
                      width: 2,
                    ),
                  ),
                );
              },
            ),
          
          // Infinity symbol with gradient
          ShaderMask(
            shaderCallback: (bounds) => AppColors.primaryGradient.createShader(
              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
            ),
            child: Icon(
              Icons.all_inclusive_rounded,
              size: widget.size * 0.5,
              color: AppColors.textWhite,
            ),
          ),
          
          // Audio wave indicators (left and right)
          if (widget.animate) ...[
            // Left wave
            Positioned(
              left: 0,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    size: Size(widget.size * 0.25, widget.size * 0.4),
                    painter: AudioWavePainter(
                      progress: _controller.value,
                      color: AppColors.primaryPurple,
                    ),
                  );
                },
              ),
            ),
            
            // Right wave
            Positioned(
              right: 0,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.flip(
                    flipX: true,
                    child: CustomPaint(
                      size: Size(widget.size * 0.25, widget.size * 0.4),
                      painter: AudioWavePainter(
                        progress: _controller.value,
                        color: AppColors.primaryPink,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Custom painter for audio wave animation
class AudioWavePainter extends CustomPainter {
  final double progress;
  final Color color;

  AudioWavePainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.6)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final waveHeight = size.height / 4;
    
    // Draw 3 wave lines with different amplitudes
    for (int i = 0; i < 3; i++) {
      final amplitude = waveHeight * (1 - i * 0.3);
      path.reset();
      
      for (double x = 0; x <= size.width; x += 2) {
        final y = size.height / 2 +
            amplitude *
                (0.5 + 0.5 * progress) *
                (i % 2 == 0 ? 1 : -1) *
                (x / size.width);
        
        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(AudioWavePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
