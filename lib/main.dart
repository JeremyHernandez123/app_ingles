import 'package:flutter/material.dart';

import 'data/questions.dart';
import 'models/question.dart';
import 'screens/explanation_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'screens/start_screen.dart';

void main() => runApp(const WordFormationLabApp());

class WordFormationLabApp extends StatelessWidget {
  const WordFormationLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Word Formation Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3949AB)),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const AppRoot(),
    );
  }
}

enum AppTab { home, questions, explanation }

/// Holds the active page tab, quiz state and shuffled question list.
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  AppTab _tab = AppTab.home;
  List<Question> _questions = [];
  int _finalScore = 0;
  bool _quizFinished = false;
  Key _quizKey = UniqueKey();

  /// Prepares a fresh shuffled question set if none exists yet.
  List<Question> _newShuffledQuestions() =>
      List<Question>.of(questionBank)..shuffle();

  /// Starts (or restarts) a game and switches to the Questions page.
  void _startNewGame() {
    setState(() {
      _questions = _newShuffledQuestions();
      _finalScore = 0;
      _quizFinished = false;
      _quizKey = UniqueKey(); // Forces a fresh QuizScreen state
      _tab = AppTab.questions;
    });
  }

  void _finishGame(int score) {
    setState(() {
      _finalScore = score;
      _quizFinished = true;
    });
  }

  void _openTab(AppTab tab) {
    setState(() {
      if (tab == AppTab.questions && _questions.isEmpty) {
        _questions = _newShuffledQuestions();
        _quizFinished = false;
        _quizKey = UniqueKey();
      }
      _tab = tab;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Widget questionsPage;
    if (_questions.isEmpty) {
      questionsPage = const SizedBox.shrink();
    } else if (_quizFinished) {
      questionsPage = ResultScreen(
        score: _finalScore,
        total: _questions.length,
        onRestart: _startNewGame,
        onOpenExplanation: () => _openTab(AppTab.explanation),
      );
    } else {
      questionsPage = QuizScreen(
        key: _quizKey,
        questions: _questions,
        onFinish: _finishGame,
        onRestart: _startNewGame,
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _tab.index,
        children: [
          StartScreen(
            totalQuestions: questionBank.length,
            onStart: _startNewGame,
            onOpenExplanation: () => _openTab(AppTab.explanation),
          ),
          questionsPage,
          ExplanationScreen(
            onStartQuiz: _startNewGame,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab.index,
        onDestinationSelected: (index) => _openTab(AppTab.values[index]),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Questions',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Explanation',
          ),
        ],
      ),
    );
  }
}
