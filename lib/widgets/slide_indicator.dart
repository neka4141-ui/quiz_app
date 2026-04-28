import 'package:flutter/material.dart';
import 'package:quiz_app/theme/theme.dart';

class SlideIndicator extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final double dotSize;
  final double spacing;

  const SlideIndicator({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    this.dotSize = 12,
    this.spacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(totalCount, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          margin: EdgeInsets.symmetric(horizontal: spacing / 2),
          width: isActive ? dotSize * 1.5 : dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            color: isActive ? QuizTheme.vibrantPurple : QuizTheme.cardBorder,
            borderRadius: BorderRadius.circular(dotSize),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: QuizTheme.vibrantPurple.withOpacity(0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                    BoxShadow(
                      color: QuizTheme.vibrantCyan.withOpacity(0.3),
                      blurRadius: 5,
                      spreadRadius: 1,
                      offset: const Offset(0, 0),
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }
}
