import 'package:flutter/material.dart';

import '../data/word_families.dart';
import '../models/question.dart';
import '../models/word_family.dart';
import 'word_family_detail_screen.dart';

/// Topic explanation page: grammar clues and word-family comparisons.
class ExplanationScreen extends StatefulWidget {
  const ExplanationScreen({
    super.key,
    this.onStartQuiz,
  });

  final VoidCallback? onStartQuiz;

  @override
  State<ExplanationScreen> createState() => _ExplanationScreenState();
}

class _ExplanationScreenState extends State<ExplanationScreen> {
  WordCategory? _selectedCategory; // null = show all categories

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final visibleGuides = _selectedCategory == null
        ? categoryGuides
        : categoryGuides
            .where((g) => g.category == _selectedCategory)
            .toList();
    final visibleFamilies = _selectedCategory == null
        ? wordFamilyStudies
        : wordFamilyStudies
            .where((s) => s.targetCategory == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Word Formation Guide',
          style: TextStyle(fontWeight: FontWeight.bold),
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
                _IntroCard(scheme: scheme),
                const SizedBox(height: 18),
                _CategoryFilterBar(
                  selected: _selectedCategory,
                  onChanged: (value) => setState(() => _selectedCategory = value),
                ),
                const SizedBox(height: 20),
                const Text(
                  'How to choose the right word form',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Look at the words right before and after the gap to identify the grammatical slot.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 12),
                for (final guide in visibleGuides) ...[
                  _CategoryGuideCard(guide: guide),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 12),
                const Text(
                  'Why this word and not another from its family?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tap any word family to compare every option side by side.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 12),
                for (final study in visibleFamilies) ...[
                  _WordFamilyPreviewCard(
                    study: study,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => WordFamilyDetailScreen(study: study),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (widget.onStartQuiz != null) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: widget.onStartQuiz,
                    icon: const Icon(Icons.quiz_rounded),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(58),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    label: const Text(
                      'Practise with questions',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: scheme.primaryContainer.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.primary.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_rounded, color: scheme.primary, size: 28),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Same family, different job',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'A base word like "care" belongs to a word family: care (noun/verb), careful (adjective), carefully (adverb), carelessness (noun). You cannot swap them freely because each one plays a different grammatical role.',
              style:
                  TextStyle(fontSize: 16, height: 1.45, color: Colors.black87),
            ),
            const SizedBox(height: 10),
            const Text(
              'Tip on prefixes: Prefixes like dis-, im- and un- usually keep the same grammatical category while reversing the meaning (possible -> impossible, both adjectives). Suffixes like -ness, -en, -ful and -ly change the category.',
              style:
                  TextStyle(fontSize: 15, height: 1.4, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryFilterBar extends StatelessWidget {
  const _CategoryFilterBar({
    required this.selected,
    required this.onChanged,
  });

  final WordCategory? selected;
  final ValueChanged<WordCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: const Text('All'),
          selected: selected == null,
          onSelected: (_) => onChanged(null),
        ),
        for (final category in WordCategory.values)
          ChoiceChip(
            label: Text(category.pluralLabel),
            selected: selected == category,
            onSelected: (_) => onChanged(category),
          ),
      ],
    );
  }
}

class _CategoryGuideCard extends StatelessWidget {
  const _CategoryGuideCard({required this.guide});

  final CategoryGuide guide;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  guide.category.pluralLabel,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: scheme.primary,
                  ),
                ),
                const Spacer(),
                Wrap(
                  spacing: 6,
                  children: [
                    for (final affix in guide.commonAffixes)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: scheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          affix,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: scheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              guide.role,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            for (final clue in guide.clues)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: scheme.primary)),
                    Expanded(
                      child: Text(clue, style: const TextStyle(fontSize: 15)),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6FA),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                guide.contrastTip,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.35,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WordFamilyPreviewCard extends StatelessWidget {
  const _WordFamilyPreviewCard({
    required this.study,
    required this.onTap,
  });

  final WordFamilyStudy study;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final parts = study.exampleSentence.split('______');

    return Card(
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      study.baseWord.toUpperCase(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${study.targetCategory.label} • ${study.affixLabel}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.arrow_forward_ios_rounded,
                      size: 16, color: scheme.primary),
                ],
              ),
              const SizedBox(height: 10),
              Text.rich(
                TextSpan(
                  style: const TextStyle(
                      fontSize: 18, height: 1.35, color: Colors.black87),
                  children: [
                    TextSpan(text: parts.first),
                    TextSpan(
                      text: study.correctWord,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B7F3B),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(text: parts.length > 1 ? parts.last : ''),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                study.whyThisWord,
                style: const TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final member in study.members)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: member.isCorrectInExample
                            ? const Color(0xFFE3F5E8)
                            : const Color(0xFFF3F4F8),
                        borderRadius: BorderRadius.circular(10),
                        border: member.isCorrectInExample
                            ? Border.all(color: const Color(0xFF1B7F3B))
                            : null,
                      ),
                      child: Text(
                        member.word,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: member.isCorrectInExample
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: member.isCorrectInExample
                              ? const Color(0xFF1B7F3B)
                              : Colors.black54,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
