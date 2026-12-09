import 'question.dart';

/// Explains how to recognise one grammatical category in a sentence.
class CategoryGuide {
  const CategoryGuide({
    required this.category,
    required this.role,
    required this.clues,
    required this.commonAffixes,
    required this.contrastTip,
  });

  final WordCategory category;
  final String role;
  final List<String> clues;
  final List<String> commonAffixes;
  final String contrastTip;
}

/// One member of a word family compared against a sample sentence.
class FamilyWordOption {
  const FamilyWordOption({
    required this.word,
    required this.partOfSpeech,
    required this.isCorrectInExample,
    required this.reason,
    required this.ownExample,
  });

  final String word;
  final String partOfSpeech;
  final bool isCorrectInExample;
  final String reason;
  final String ownExample;
}

/// Deep dive into one word family: why one word fits and the others do not.
class WordFamilyStudy {
  const WordFamilyStudy({
    required this.baseWord,
    required this.coreMeaning,
    required this.targetCategory,
    required this.affix,
    required this.exampleSentence,
    required this.correctWord,
    required this.whyThisWord,
    required this.members,
  });

  final String baseWord;
  final String coreMeaning;
  final WordCategory targetCategory;
  final String affix;
  final String exampleSentence; // Contains "______"
  final String correctWord;
  final String whyThisWord;
  final List<FamilyWordOption> members;

  String get affixLabel =>
      affix.startsWith('-') ? 'Suffix $affix' : 'Prefix $affix';
}
