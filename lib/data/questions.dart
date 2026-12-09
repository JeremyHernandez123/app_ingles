import '../models/question.dart';

/// 12 questions: 3 nouns, 3 verbs, 3 adjectives, 3 adverbs.
/// All of them involve a prefix or a suffix.
const List<Question> questionBank = [
  // ---------- NOUNS ----------
  Question(
    baseWord: 'kind',
    sentence: 'Thank you for your ______ to my family.',
    options: ['unkind', 'kindly', 'kindness', 'kinder'],
    correctIndex: 2,
    category: WordCategory.noun,
    affix: '-ness',
    explanation:
        "After 'your' we need a noun. The suffix -ness turns the adjective 'kind' into the noun 'kindness'.",
  ),
  Question(
    baseWord: 'teach',
    sentence: 'My ______ gave us extra homework last night.',
    options: ['teach', 'teacher', 'taught', 'teachable'],
    correctIndex: 1,
    category: WordCategory.noun,
    affix: '-er',
    explanation:
        "After 'My' we need a noun for a person. The suffix -er turns the verb 'teach' into the noun 'teacher'.",
  ),
  Question(
    baseWord: 'move',
    sentence: 'The ______ of the dancers was graceful.',
    options: ['movable', 'moved', 'movingly', 'movement'],
    correctIndex: 3,
    category: WordCategory.noun,
    affix: '-ment',
    explanation:
        "After 'The' we need a noun. The suffix -ment turns the verb 'move' into the noun 'movement'.",
  ),

  // ---------- VERBS ----------
  Question(
    baseWord: 'strength',
    sentence: 'Regular exercise will ______ your muscles.',
    options: ['strengthen', 'strength', 'strong', 'strongly'],
    correctIndex: 0,
    category: WordCategory.verb,
    affix: '-en',
    explanation:
        "After 'will' we need a verb. The suffix -en turns the noun 'strength' into the verb 'strengthen' (make stronger).",
  ),
  Question(
    baseWord: 'simple',
    sentence: 'Can you ______ this explanation for me?',
    options: ['simply', 'simplicity', 'simplify', 'simple'],
    correctIndex: 2,
    category: WordCategory.verb,
    affix: '-ify',
    explanation:
        "After 'Can you' we need a verb. The suffix -ify turns the adjective 'simple' into the verb 'simplify' (make simpler).",
  ),
  Question(
    baseWord: 'appear',
    sentence: 'The magician made the coin ______ in front of us.',
    options: ['appearance', 'disappear', 'disappearance', 'apparently'],
    correctIndex: 1,
    category: WordCategory.verb,
    affix: 'dis-',
    explanation:
        "After 'made the coin' we need a base verb. The prefix dis- reverses the verb 'appear', so 'disappear' means to stop being seen.",
  ),

  // ---------- ADJECTIVES ----------
  Question(
    baseWord: 'care',
    sentence: 'Be ______ when you cross the busy road.',
    options: ['carefully', 'care', 'careful', 'carelessness'],
    correctIndex: 2,
    category: WordCategory.adjective,
    affix: '-ful',
    explanation:
        "After 'Be' we need an adjective. The suffix -ful turns the noun 'care' into the adjective 'careful' (full of care).",
  ),
  Question(
    baseWord: 'enjoy',
    sentence: 'The trip to the museum was very ______.',
    options: ['enjoyment', 'enjoy', 'enjoyably', 'enjoyable'],
    correctIndex: 3,
    category: WordCategory.adjective,
    affix: '-able',
    explanation:
        "After 'was very' we need an adjective. The suffix -able turns the verb 'enjoy' into the adjective 'enjoyable'.",
  ),
  Question(
    baseWord: 'possible',
    sentence: 'It is ______ to finish this puzzle in one minute.',
    options: ['possibly', 'impossible', 'possibility', 'impossibly'],
    correctIndex: 1,
    category: WordCategory.adjective,
    affix: 'im-',
    explanation:
        "After 'It is' we need an adjective. The prefix im- gives the adjective 'possible' the opposite meaning: 'impossible'.",
  ),

  // ---------- ADVERBS ----------
  Question(
    baseWord: 'happy',
    sentence: 'She smiled ______ when she saw the gift.',
    options: ['happiness', 'happy', 'unhappy', 'happily'],
    correctIndex: 3,
    category: WordCategory.adverb,
    affix: '-ly',
    explanation:
        "An adverb describes how she smiled. The suffix -ly turns the adjective 'happy' into the adverb 'happily' (y changes to i).",
  ),
  Question(
    baseWord: 'quick',
    sentence: 'The rabbit ran ______ across the field.',
    options: ['quickness', 'quickly', 'quicken', 'quickest'],
    correctIndex: 1,
    category: WordCategory.adverb,
    affix: '-ly',
    explanation:
        "An adverb describes how the rabbit ran. The suffix -ly turns the adjective 'quick' into the adverb 'quickly'.",
  ),
  Question(
    baseWord: 'clear',
    sentence: 'Please speak ______ so everyone can hear you.',
    options: ['clearly', 'clearness', 'clarify', 'unclear'],
    correctIndex: 0,
    category: WordCategory.adverb,
    affix: '-ly',
    explanation:
        "An adverb describes how you speak. The suffix -ly turns the adjective 'clear' into the adverb 'clearly'.",
  ),
];