import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/features/ai/presentation/widgets/gemini_voice_overlay.dart';

/// A floating AI mic button that opens the Gemini-style voice overlay.
/// Designed to be placed as a global floating button in the HomeScreen.
class AIVoiceButton extends StatefulWidget {
  const AIVoiceButton({super.key});

  @override
  State<AIVoiceButton> createState() => _AIVoiceButtonState();
}

class _AIVoiceButtonState extends State<AIVoiceButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;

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
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        final glowOpacity = 0.3 + (_glowController.value * 0.3);
        return Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF6B46F5),
                Color(0xFFE94D88),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPurple.withOpacity(glowOpacity),
                blurRadius: 16 + (_glowController.value * 8),
                spreadRadius: 2 + (_glowController.value * 2),
              ),
              BoxShadow(
                color: AppColors.primaryPink.withOpacity(glowOpacity * 0.5),
                blurRadius: 20 + (_glowController.value * 10),
                spreadRadius: 1,
                offset: const Offset(2, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () => GeminiVoiceOverlay.show(context),
              child: const Center(
                child: Icon(
                  Icons.mic,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
