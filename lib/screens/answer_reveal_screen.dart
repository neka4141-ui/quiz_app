import 'package:flutter/material.dart';
import 'package:quiz_app/models/question.dart';
import 'package:quiz_app/theme/theme.dart';
import 'package:quiz_app/widgets/neon_card.dart';

class AnswerRevealScreen extends StatelessWidget {
  final Question question;
  final String? selectedAnswer;
  final bool isCorrect;
  final VoidCallback onNext;

  const AnswerRevealScreen({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.isCorrect,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0F1A),
              Color(0xFF1A1A2E),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                NeonCard(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isCorrect ? Icons.check_circle : Icons.cancel,
                        size: 80,
                        color: isCorrect ? QuizTheme.success : QuizTheme.error,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        isCorrect ? 'Correct!' : 'Wrong!',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              color: isCorrect ? QuizTheme.success : QuizTheme.error,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        question.text,
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      if (selectedAnswer != null && !isCorrect)
                        Column(
                          children: [
                            Text(
                              'Your answer:',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: QuizTheme.textSecondary,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: QuizTheme.error.withOpacity(0.2),
                                border: Border.all(color: QuizTheme.error),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                selectedAnswer!,
                                style: const TextStyle(color: QuizTheme.error),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      Text(
                        'Correct answer:',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: QuizTheme.textSecondary,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: QuizTheme.success.withOpacity(0.2),
                          border: Border.all(color: QuizTheme.success),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          question.correctAnswer,
                          style: const TextStyle(color: QuizTheme.success),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: QuizTheme.vibrantPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
