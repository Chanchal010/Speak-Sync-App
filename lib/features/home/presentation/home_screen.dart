import 'package:flutter/material.dart';
import 'package:speak_sync_app/features/tasks/presentation/tasks_screen.dart';
import 'package:speak_sync_app/features/calendar/presentation/calendar_screen.dart';
import 'package:speak_sync_app/features/habits/presentation/habits_screen.dart';
import 'package:speak_sync_app/features/ai/presentation/widgets/gemini_voice_overlay.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _glowController;

  // ──────────────────────────────────────────────
  // GEOMETRY CONSTANTS (strict, derived values)
  // ──────────────────────────────────────────────
  static const double buttonDiameter = 66.0;
  static const double buttonRadius = buttonDiameter / 2; // 33.0
  static const double barHeight = 72.0;
  static const double cornerRadius = 24.0;
  static const double horizontalMargin = 14.0;
  // Overhang controls how much the button sticks out above the custom paint's bounding box.
  // We set overhang to exactly the button radius so the button's equator aligns with CustomPaint y=0.
  static const double buttonOverhang = buttonRadius; // 33.0

  final List<Widget> _screens = [
    const TasksScreen(),
    const CalendarScreen(),
    const HabitsScreen(),
    const MoreScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  // ──────────────────────────────────────────────
  // BOTTOM NAV BAR (Stack layout)
  // ──────────────────────────────────────────────
  Widget _buildBottomBar() {
    final screenWidth = MediaQuery.of(context).size.width;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final totalBarHeight = barHeight + bottomPadding;

    return SizedBox(
      height: totalBarHeight + buttonOverhang,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ① Floating rounded card with semicircular notch
          Positioned(
            left: horizontalMargin,
            right: horizontalMargin,
            bottom: 0,
            child: CustomPaint(
              size: Size(screenWidth - horizontalMargin * 2, totalBarHeight),
              painter: _NotchedCardPainter(
                cardColor: const Color(0xFF1E2340),
                buttonRadius: buttonRadius,
                cornerRadius: cornerRadius,
              ),
            ),
          ),

          // ② Button shadow (drawn behind button for "depth into notch" effect)
          Positioned(
            top: buttonOverhang - 2,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: buttonDiameter + 4,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ③ Center AI mic button (50% above bar, 50% embedded in notch)
          Positioned(
            top: 0, // button top = buttonOverhang above bar top
            left: 0,
            right: 0,
            child: Center(child: _buildCenterButton()),
          ),

          // ④ Navigation items
          Positioned(
            left: horizontalMargin,
            right: horizontalMargin,
            bottom: bottomPadding + 2,
            child: SizedBox(
              height: 64,
              child: Row(
                children: [
                  Expanded(
                      child: _buildNavItem(
                          0, Icons.check_circle_outline, 'Task')),
                  Expanded(
                      child:
                          _buildNavItem(1, Icons.calendar_today, 'Calendar')),
                  // Exact gap matching the button diameter
                  SizedBox(width: buttonDiameter + 8),
                  Expanded(
                      child:
                          _buildNavItem(2, Icons.favorite_border, 'Habit')),
                  Expanded(
                      child: _buildNavItem(3, Icons.more_horiz, 'More')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // CENTER BUTTON (gradient + animated glow)
  // ──────────────────────────────────────────────
  Widget _buildCenterButton() {
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        final glowOpacity = 0.25 + (_glowController.value * 0.25);
        return GestureDetector(
          onTap: () => GeminiVoiceOverlay.show(context),
          child: Container(
            width: buttonDiameter,
            height: buttonDiameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6B46F5), Color(0xFFE94D88)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryPurple.withOpacity(glowOpacity),
                  blurRadius: 14 + (_glowController.value * 6),
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: AppColors.primaryPink.withOpacity(glowOpacity * 0.4),
                  blurRadius: 18,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.mic, color: Colors.white, size: 30),
          ),
        );
      },
    );
  }

  // ──────────────────────────────────────────────
  // NAV ITEM
  // ──────────────────────────────────────────────
  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;

    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primaryPurple : AppColors.textGray,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? AppColors.primaryPurple : AppColors.textGray,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════
// CUSTOM PAINTER: Rounded card + true semicircle notch
// ══════════════════════════════════════════════════
//
// Geometry:
//  ┌─────────────╲         ╱─────────────┐
//  │              ╲       ╱   ← true     │
//  │               ╲     ╱   semicircular│
//  │                ╰───╯    arc         │
//  │                                     │
//  └─────────────────────────────────────┘
//
// The notch is a perfect semicircle (via arcToPoint)
// centered at the horizontal midpoint of the card.
// Radius = buttonRadius + notchMargin = 39px
//
class _NotchedCardPainter extends CustomPainter {
  final Color cardColor;
  final double buttonRadius;
  final double cornerRadius;

  _NotchedCardPainter({
    required this.cardColor,
    required this.buttonRadius,
    required this.cornerRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;

    // The button's center exactly aligns with y = 0 of this canvas.
    final buttonCenterY = 0.0;
    // The flat top edge of the navigation bar sits lower, creating room for the upward sweep.
    final barTop = 16.0; 

    // The radius of the crater cradling the button (1px visual gap for integration)
    final craterRadius = buttonRadius + 1.0; 
    
    // Width of the horizontal transition curve
    final curveWidth = 40.0;

    final path = Path();

    // ── Build Continuous Flowing Path ──

    // 1. Start at top-left, past the corner radius
    path.moveTo(0, barTop + cornerRadius);
    path.arcToPoint(
      Offset(cornerRadius, barTop),
      radius: Radius.circular(cornerRadius),
      clockwise: true,
    );

    // 2. Flat left top edge up to the start of the sweep
    final notchStartX = centerX - craterRadius;
    final curveStartX = notchStartX - curveWidth;
    path.lineTo(curveStartX, barTop);

    // 3. Fluid upward S-curve sweeping into the crater lip
    path.cubicTo(
      curveStartX + curveWidth * 0.5, barTop,         // control 1: horizontal outward from top edge
      notchStartX - curveWidth * 0.2, buttonCenterY,  // control 2: horizontal inward to crater lip
      notchStartX, buttonCenterY,                     // destination: left lip of crater
    );

    // 4. Perfect semicircular concave dip (cradling the bottom half of the button)
    // Sweeps from left lip to right lip downwards (counter-clockwise in standard math, clockwise:false in Flutter)
    path.arcToPoint(
      Offset(centerX + craterRadius, buttonCenterY),
      radius: Radius.circular(craterRadius),
      clockwise: false, 
    );

    // 5. Fluid downward S-curve sweeping back to the flat right top edge
    final curveEndX = centerX + craterRadius + curveWidth;
    path.cubicTo(
      centerX + craterRadius + curveWidth * 0.2, buttonCenterY, // control 1: horizontal outward from right lip
      curveEndX - curveWidth * 0.5, barTop,                     // control 2: horizontal inward from top edge
      curveEndX, barTop,                                        // destination: start of right flat edge
    );

    // 6. Flat right top edge & Top-right corner
    path.lineTo(size.width - cornerRadius, barTop);
    path.arcToPoint(
      Offset(size.width, barTop + cornerRadius),
      radius: Radius.circular(cornerRadius),
      clockwise: true,
    );

    // 7. Right edge & Bottom-right corner
    path.lineTo(size.width, size.height - cornerRadius);
    path.arcToPoint(
      Offset(size.width - cornerRadius, size.height),
      radius: Radius.circular(cornerRadius),
      clockwise: true,
    );

    // 8. Bottom edge & Bottom-left corner
    path.lineTo(cornerRadius, size.height);
    path.arcToPoint(
      Offset(0, size.height - cornerRadius),
      radius: Radius.circular(cornerRadius),
      clockwise: true,
    );

    path.close();

    // ── Draw shadow (offset below for floating effect) ──
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    canvas.drawPath(path.shift(const Offset(0, 6)), shadowPaint);

    // ── Draw the card ──
    final cardPaint = Paint()
      ..color = cardColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, cardPaint);

    // ── Subtle edge highlight for structural realism ──
    final edgePaint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawPath(path, edgePaint);
  }

  @override
  bool shouldRepaint(covariant _NotchedCardPainter old) {
    return old.cardColor != cardColor ||
        old.buttonRadius != buttonRadius ||
        old.cornerRadius != cornerRadius;
  }
}

// ──────────────────────────────────────────────
// PLACEHOLDER SCREEN
// ──────────────────────────────────────────────
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: const Center(
        child: Text(
          'More Features\nComing Soon',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textLight,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
