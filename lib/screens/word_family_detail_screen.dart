import 'package:flutter/material.dart';

import '../models/question.dart';
import '../models/word_family.dart';
import '../widgets/sentence_card.dart';

/// Compares every member of one word family against an example sentence.
class WordFamilyDetailScreen extends StatelessWidget {
  const WordFamilyDetailScreen({
    super.key,
    required this.study,
  });

  final WordFamilyStudy study;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Word family: ${study.baseWord}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _TagChip(
                      label: 'BASE WORD: ${study.baseWord}',
                      background: scheme.primaryContainer,
                      foreground: scheme.onPrimaryContainer,
                    ),
                    _TagChip(
                      label: study.targetCategory.label,
                      background: scheme.secondaryContainer,
                      foreground: scheme.onSecondaryContainer,
                    ),
                    _TagChip(
                      label: study.affixLabel,
                      background: Colors.white,
                      foreground: scheme.primary,
                      borderColor: scheme.outlineVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Core meaning: ${study.coreMeaning}',
                  style: const TextStyle(fontSize: 17, color: Colors.black54),
                ),
                const SizedBox(height: 16),
                SentenceCard(
                  sentence: study.exampleSentence,
                  answer: study.correctWord,
                  revealed: true,
                  fontSize: 24,
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F5E8),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF1B7F3B)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Why '${study.correctWord}'?",
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B7F3B),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        study.whyThisWord,
                        style: const TextStyle(
                          fontSize: 17,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Why use this word and not another from its family?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                for (final member in study.members) ...[
                  _FamilyMemberCard(member: member),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    required this.background,
    required this.foreground,
    this.borderColor,
  });

  final String label;
  final Color background;
  final Color foreground;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(24),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: foreground,
        ),
      ),
    );
  }
}

class _FamilyMemberCard extends StatelessWidget {
  const _FamilyMemberCard({required this.member});

  final FamilyWordOption member;

  @override
  Widget build(BuildContext context) {
    final isCorrect = member.isCorrectInExample;
    final accent =
        isCorrect ? const Color(0xFF1B7F3B) : const Color(0xFFC62828);
    final bg = isCorrect ? const Color(0xFFF3FBF5) : Colors.white;
    final border =
        isCorrect ? const Color(0xFF1B7F3B) : const Color(0xFFE0E2EC);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border, width: isCorrect ? 2 : 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel_outlined,
                color: accent,
                size: 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  member.word,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isCorrect ? accent : Colors.black87,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isCorrect
                      ? const Color(0xFFE3F5E8)
                      : const Color(0xFFF1F3F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  member.partOfSpeech,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isCorrect ? accent : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            member.reason,
            style: const TextStyle(
              fontSize: 16,
              height: 1.4,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Example: "${member.ownExample}"',
            style: const TextStyle(
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
