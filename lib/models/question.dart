/// Grammatical categories practised in the app.
enum WordCategory { noun, verb, adjective, adverb }

extension WordCategoryText on WordCategory {
  /// "a noun", "an adjective", ...
  String get withArticle {
    final isVowel = this == WordCategory.adjective || this == WordCategory.adverb;
    return '${isVowel ? 'an' : 'a'} $name';
  }

  /// Capitalised singular name, e.g. "Noun".
  String get label => name[0].toUpperCase() + name.substring(1);

  /// Capitalised plural name, e.g. "Nouns".
  String get pluralLabel => '${label}s';
}

/// One sentence-completion question.
class Question {
  const Question({
    required this.baseWord,
    required this.sentence,
    required this.options,
    required this.correctIndex,
    required this.category,
    required this.explanation,
    this.affix,
  });

  final String baseWord;
  final String sentence; // Contains "______" as the gap
  final List<String> options;
  final int correctIndex;
  final WordCategory category;
  final String? affix; // e.g. "-ness" (suffix) or "dis-" (prefix)
  final String explanation;

  String get correctAnswer => options[correctIndex];

  /// "Suffix -ness" / "Prefix dis-" (null when there is no affix).
  String? get affixLabel {
    final a = affix;
    if (a == null) return null;
    return a.startsWith('-') ? 'Suffix $a' : 'Prefix $a';
  }
}