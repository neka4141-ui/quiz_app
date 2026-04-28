import 'package:flutter/material.dart';
import 'package:quiz_app/theme/theme.dart';

class NeonCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool isInteractive;
  final bool isHovered;

  const NeonCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 20,
    this.isInteractive = false,
    this.isHovered = false,
  });

  @override
  Widget build(BuildContext context) {
    final decoration = GlassmorphicDecoration(
      blur: isHovered ? 25 : 20,
      opacity: 0.15,
      borderRadius: BorderRadius.circular(borderRadius),
    );

    final card = Container(
      padding: padding,
      decoration: decoration,
      child: child,
    );

    if (onTap == null) {
      return card;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: isInteractive
              ? BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      QuizTheme.cardSurface.withOpacity(isHovered ? 0.25 : 0.2),
                      QuizTheme.cardSurface.withOpacity(isHovered ? 0.2 : 0.15),
                    ],
                  ),
                  border: Border.all(
                    color: isHovered
                        ? QuizTheme.vibrantCyan.withOpacity(0.5)
                        : QuizTheme.cardBorder,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(borderRadius),
                  boxShadow: [
                    BoxShadow(
                      color: QuizTheme.vibrantPurple.withOpacity(isHovered ? 0.3 : 0.15),
                      blurRadius: isHovered ? 25 : 20,
                      spreadRadius: isHovered ? 3 : 1,
                      offset: const Offset(0, 8),
                    ),
                    if (isHovered)
                      BoxShadow(
                        color: QuizTheme.vibrantCyan.withOpacity(0.15),
                        blurRadius: 20,
                        spreadRadius: 0,
                        offset: const Offset(0, -2),
                      ),
                  ],
                )
              : null,
          child: card,
        ),
      ),
    );
  }
}
