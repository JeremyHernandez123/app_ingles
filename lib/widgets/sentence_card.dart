import 'package:flutter/material.dart';

/// Displays a sentence with a blank gap or the revealed answer highlighted.
class SentenceCard extends StatelessWidget {
  const SentenceCard({
    super.key,
    required this.sentence,
    required this.answer,
    required this.revealed,
    this.fontSize = 26,
  });

  final String sentence; // Contains "______" as the gap
  final String answer;
  final bool revealed;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final parts = sentence.split('______');
    final baseStyle = TextStyle(
      fontSize: fontSize,
      height: 1.4,
      color: Colors.black87,
    );

    final gapStyle = revealed
        ? baseStyle.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1B7F3B),
            decoration: TextDecoration.underline,
          )
        : baseStyle.copyWith(
            fontWeight: FontWeight.bold,
            color: scheme.primary,
          );

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text.rich(
          TextSpan(
            style: baseStyle,
            children: [
              TextSpan(text: parts.first),
              TextSpan(
                text: revealed ? answer : '______',
                style: gapStyle,
              ),
              TextSpan(text: parts.length > 1 ? parts.last : ''),
            ],
          ),
        ),
      ),
    );
  }
}
