import 'package:flutter/material.dart';

import '../models/question.dart';

/// Green/red card with icon, grammatical category and explanation.
class FeedbackCard extends StatelessWidget {
  const FeedbackCard({
    super.key,
    required this.question,
    required this.isCorrect,
    this.onCompareFamily,
  });

  final Question question;
  final bool isCorrect;
  final VoidCallback? onCompareFamily;

  @override
  Widget build(BuildContext context) {
    final Color main =
        isCorrect ? const Color(0xFF1B7F3B) : const Color(0xFFC62828);
    final Color bg =
        isCorrect ? const Color(0xFFE3F5E8) : const Color(0xFFFDE7E9);

    final answer = question.correctAnswer;
    final category = question.category.withArticle;
    final headline = isCorrect
        ? "Correct! '$answer' is $category."
        : "Not quite. The correct answer is '$answer', which is $category.";

    return Semantics(
      liveRegion: true, // Screen readers announce the feedback
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: main, width: 2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(isCorrect ? Icons.check_circle : Icons.cancel,
                color: main, size: 36),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    headline,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: main,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    question.explanation,
                    style: const TextStyle(
                        fontSize: 20, height: 1.35, color: Colors.black87),
                  ),
                  if (question.affixLabel != null) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Chip(
                          avatar: Icon(Icons.extension, size: 20, color: main),
                          label: Text(
                            question.affixLabel!,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(color: main),
                        ),
                        if (onCompareFamily != null)
                          OutlinedButton.icon(
                            onPressed: onCompareFamily,
                            icon: Icon(Icons.compare_arrows_rounded,
                                size: 20, color: main),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: main,
                              side: BorderSide(color: main),
                            ),
                            label: const Text(
                              'Why not the other words?',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}