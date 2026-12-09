import 'package:flutter/material.dart';

import '../data/word_families.dart';
import '../models/question.dart';
import '../widgets/feedback_card.dart';
import '../widgets/option_button.dart';
import '../widgets/progress_header.dart';
import '../widgets/sentence_card.dart';
import 'word_family_detail_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.questions,
    required this.onFinish,
    required this.onRestart,
  });

  final List<Question> questions;
  final ValueChanged<int> onFinish; // Called with the final score
  final VoidCallback onRestart;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selected; // null = not answered yet
  final ScrollController _scroll = ScrollController();

  Question get _question => widget.questions[_index];
  bool get _answered => _selected != null;
  bool get _isLast => _index == widget.questions.length - 1;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Handles an answer. Ignored if already answered (prevents double scoring).
  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      if (i == _question.correctIndex) _score++;
    });
    // Scroll down so the feedback is visible on small windows
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _next() {
    if (!_answered) return;
    if (_isLast) {
      widget.onFinish(_score);
      return;
    }
    setState(() {
      _index++;
      _selected = null;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  OptionState _stateFor(int i) {
    if (!_answered) return OptionState.idle;
    if (i == _question.correctIndex) return OptionState.correct;
    if (i == _selected) return OptionState.wrong;
    return OptionState.dimmed;
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.questions.length;
    final completed = _index + (_answered ? 1 : 0);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Formation Lab',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: widget.onRestart,
              icon: const Icon(Icons.refresh),
              label: const Text('Restart', style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProgressHeader(
                  current: _index + 1,
                  total: total,
                  score: _score,
                  progress: completed / total,
                ),
                const SizedBox(height: 20),
                // Base word
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'BASE WORD: ${_question.baseWord}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SentenceCard(
                  sentence: _question.sentence,
                  answer: _question.correctAnswer,
                  revealed: _answered,
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    'Choose the correct word form:',
                    style: TextStyle(fontSize: 18, color: Colors.black54),
                  ),
                ),
                for (int i = 0; i < _question.options.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: OptionButton(
                      label: _question.options[i],
                      state: _stateFor(i),
                      onTap: _answered ? null : () => _select(i),
                    ),
                  ),
                if (_answered) ...[
                  const SizedBox(height: 4),
                  Builder(
                    builder: (context) {
                      final study = findWordFamilyByBaseWord(_question.baseWord);
                      return FeedbackCard(
                        question: _question,
                        isCorrect: _selected == _question.correctIndex,
                        onCompareFamily: study == null
                            ? null
                            : () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        WordFamilyDetailScreen(study: study),
                                  ),
                                ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _next,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(60),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(
                      _isLast ? 'See results' : 'Next',
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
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