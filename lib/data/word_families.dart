import '../models/question.dart';
import '../models/word_family.dart';

/// Quick grammar rules for choosing the right member of a word family.
const List<CategoryGuide> categoryGuides = [
  CategoryGuide(
    category: WordCategory.noun,
    role: 'Names a person, thing, idea or action.',
    clues: [
      'After articles: "the ______", "a ______"',
      'After possessives: "my ______", "your ______"',
      'Before "of": "the ______ of the dancers"',
    ],
    commonAffixes: ['-ness', '-er', '-ment'],
    contrastTip:
        'Do not use an adjective ("kind") or adverb ("kindly") where a thing or quality is needed after "your" or "the".',
  ),
  CategoryGuide(
    category: WordCategory.verb,
    role: 'Shows an action or a state of being.',
    clues: [
      'After modal verbs: "will ______", "can you ______"',
      'After "made + object": "made the coin ______"',
      'Before an object noun: "______ your muscles"',
    ],
    commonAffixes: ['-en', '-ify', 'dis-'],
    contrastTip:
        'After "will" or "can", you need the base verb ("strengthen"), never a noun ("strength") or adjective ("strong").',
  ),
  CategoryGuide(
    category: WordCategory.adjective,
    role: 'Describes a noun or tells us what someone/something is like.',
    clues: [
      'After "be": "Be ______", "It is ______"',
      'After intensifiers: "was very ______"',
      'Before a noun: "a ______ road"',
    ],
    commonAffixes: ['-ful', '-able', 'im-'],
    contrastTip:
        'After "be" or "very", use an adjective ("careful", "enjoyable"), not an adverb ("carefully") or noun ("carelessness").',
  ),
  CategoryGuide(
    category: WordCategory.adverb,
    role: 'Describes how, when or how much an action happens.',
    clues: [
      'After an action verb: "smiled ______", "ran ______", "speak ______"',
      'Often answers the question "How?"',
      'Watch spelling changes: happy -> happily (y becomes i)',
    ],
    commonAffixes: ['-ly'],
    contrastTip:
        'When modifying a verb ("ran", "smiled", "speak"), use the -ly adverb ("quickly"), not the adjective ("quick") or noun ("quickness").',
  ),
];

/// Word-family comparisons showing why one form fits and the others do not.
const List<WordFamilyStudy> wordFamilyStudies = [
  WordFamilyStudy(
    baseWord: 'kind',
    coreMeaning: 'friendly, caring and helpful',
    targetCategory: WordCategory.noun,
    affix: '-ness',
    exampleSentence: 'Thank you for your ______ to my family.',
    correctWord: 'kindness',
    whyThisWord:
        'After the possessive "your", the sentence needs a noun naming the quality shown to the family.',
    members: [
      FamilyWordOption(
        word: 'kindness',
        partOfSpeech: 'Noun',
        isCorrectInExample: true,
        reason:
            'Fits after "your". Suffix -ness turns the adjective "kind" into an abstract noun.',
        ownExample: 'Everyone remembered his kindness.',
      ),
      FamilyWordOption(
        word: 'unkind',
        partOfSpeech: 'Adjective (opposite)',
        isCorrectInExample: false,
        reason:
            'An adjective cannot sit alone after "your" without a noun, and prefix un- gives the opposite meaning.',
        ownExample: 'That was an unkind comment.',
      ),
      FamilyWordOption(
        word: 'kindly',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'Adverbs describe how an action is done (a verb), not a thing possessed after "your".',
        ownExample: 'She spoke kindly to the nervous child.',
      ),
      FamilyWordOption(
        word: 'kinder',
        partOfSpeech: 'Comparative adjective',
        isCorrectInExample: false,
        reason:
            'Compares two people or things; it cannot act as the noun after "your".',
        ownExample: 'This new rule is kinder to beginners.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'teach',
    coreMeaning: 'help someone learn',
    targetCategory: WordCategory.noun,
    affix: '-er',
    exampleSentence: 'My ______ gave us extra homework last night.',
    correctWord: 'teacher',
    whyThisWord:
        'After "My" and before the verb "gave", we need a noun naming the person who does the action.',
    members: [
      FamilyWordOption(
        word: 'teacher',
        partOfSpeech: 'Noun (person)',
        isCorrectInExample: true,
        reason:
            'Suffix -er turns the verb "teach" into the person who performs the action.',
        ownExample: 'Our English teacher explained the rules clearly.',
      ),
      FamilyWordOption(
        word: 'teach',
        partOfSpeech: 'Verb (base form)',
        isCorrectInExample: false,
        reason:
            '"Teach" is a verb, so it cannot be the subject after "My".',
        ownExample: 'I want to teach maths one day.',
      ),
      FamilyWordOption(
        word: 'taught',
        partOfSpeech: 'Verb (past tense)',
        isCorrectInExample: false,
        reason:
            'A past-tense verb cannot follow "My" as the subject of "gave".',
        ownExample: 'She taught us how prefixes work.',
      ),
      FamilyWordOption(
        word: 'teachable',
        partOfSpeech: 'Adjective',
        isCorrectInExample: false,
        reason:
            'Means "able to be taught" and describes a noun rather than naming a person.',
        ownExample: 'He has a positive, teachable attitude.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'move',
    coreMeaning: 'change position or go from one place to another',
    targetCategory: WordCategory.noun,
    affix: '-ment',
    exampleSentence: 'The ______ of the dancers was graceful.',
    correctWord: 'movement',
    whyThisWord:
        'Between "The" and "of", we need a noun to serve as the subject of "was graceful".',
    members: [
      FamilyWordOption(
        word: 'movement',
        partOfSpeech: 'Noun',
        isCorrectInExample: true,
        reason:
            'Fits in "The ______ of ...". Suffix -ment creates a noun from the verb "move".',
        ownExample: 'The sudden movement surprised the cat.',
      ),
      FamilyWordOption(
        word: 'movable',
        partOfSpeech: 'Adjective',
        isCorrectInExample: false,
        reason:
            'An adjective needs a noun after it ("the movable chair"); it cannot stand alone before "of".',
        ownExample: 'The stage has movable walls.',
      ),
      FamilyWordOption(
        word: 'moved',
        partOfSpeech: 'Verb / Adjective',
        isCorrectInExample: false,
        reason:
            'A past verb or participle does not fit the noun slot "The ______ of the dancers".',
        ownExample: 'They moved slowly across the hall.',
      ),
      FamilyWordOption(
        word: 'movingly',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'Adverbs describe verbs or adjectives; they cannot be the subject after "The".',
        ownExample: 'She spoke movingly about her childhood.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'strength',
    coreMeaning: 'power or physical force',
    targetCategory: WordCategory.verb,
    affix: '-en',
    exampleSentence: 'Regular exercise will ______ your muscles.',
    correctWord: 'strengthen',
    whyThisWord:
        'After the modal "will" and before the object "your muscles", we need an action verb.',
    members: [
      FamilyWordOption(
        word: 'strengthen',
        partOfSpeech: 'Verb',
        isCorrectInExample: true,
        reason:
            'Fits after "will". Suffix -en turns the noun "strength" into a verb meaning "make stronger".',
        ownExample: 'Practice will strengthen your confidence.',
      ),
      FamilyWordOption(
        word: 'strength',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A noun cannot follow the modal verb "will" without an action verb.',
        ownExample: 'She showed great strength during the race.',
      ),
      FamilyWordOption(
        word: 'strong',
        partOfSpeech: 'Adjective',
        isCorrectInExample: false,
        reason:
            'An adjective describes a noun; after "will", English requires a verb.',
        ownExample: 'Regular exercise keeps your muscles strong.',
      ),
      FamilyWordOption(
        word: 'strongly',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'An adverb modifies a verb or adjective; it cannot replace the main verb after "will".',
        ownExample: 'I strongly agree with your idea.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'simple',
    coreMeaning: 'easy to understand, not complicated',
    targetCategory: WordCategory.verb,
    affix: '-ify',
    exampleSentence: 'Can you ______ this explanation for me?',
    correctWord: 'simplify',
    whyThisWord:
        'In the question "Can you ______ ...?", "Can" needs a base verb after the subject "you".',
    members: [
      FamilyWordOption(
        word: 'simplify',
        partOfSpeech: 'Verb',
        isCorrectInExample: true,
        reason:
            'Fits after "Can you". Suffix -ify turns "simple" into a verb meaning "make simpler".',
        ownExample: 'Let us simplify the instructions for new users.',
      ),
      FamilyWordOption(
        word: 'simply',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'An adverb describes how an action happens, so there would be no main verb in "Can you simply this?".',
        ownExample: 'The answer is simply "no".',
      ),
      FamilyWordOption(
        word: 'simplicity',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A noun cannot follow "Can you" as the action verb.',
        ownExample: 'I love the simplicity of this design.',
      ),
      FamilyWordOption(
        word: 'simple',
        partOfSpeech: 'Adjective',
        isCorrectInExample: false,
        reason:
            'An adjective describes a noun ("a simple explanation"); it is not an action after "Can you".',
        ownExample: 'That was a very simple question.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'appear',
    coreMeaning: 'become visible',
    targetCategory: WordCategory.verb,
    affix: 'dis-',
    exampleSentence: 'The magician made the coin ______ in front of us.',
    correctWord: 'disappear',
    whyThisWord:
        'The structure "made + object + base verb" needs a verb, and a magician makes things vanish (opposite of appear).',
    members: [
      FamilyWordOption(
        word: 'disappear',
        partOfSpeech: 'Verb (opposite)',
        isCorrectInExample: true,
        reason:
            'Prefix dis- reverses the verb "appear" while keeping it a base verb after "made the coin".',
        ownExample: 'The dark clouds began to disappear.',
      ),
      FamilyWordOption(
        word: 'appearance',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A noun cannot follow "made the coin" to express what the coin did.',
        ownExample: 'His sudden appearance surprised everyone.',
      ),
      FamilyWordOption(
        word: 'disappearance',
        partOfSpeech: 'Noun (opposite)',
        isCorrectInExample: false,
        reason:
            'Has the right negative idea, but -ance makes it a noun instead of the verb needed after "made the coin".',
        ownExample: 'The disappearance of the keys was a mystery.',
      ),
      FamilyWordOption(
        word: 'apparently',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'An adverb comments on a whole sentence ("apparently, it worked"); it cannot act as a verb.',
        ownExample: 'Apparently, the train arrived early.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'care',
    coreMeaning: 'attention and concern to avoid mistakes or harm',
    targetCategory: WordCategory.adjective,
    affix: '-ful',
    exampleSentence: 'Be ______ when you cross the busy road.',
    correctWord: 'careful',
    whyThisWord:
        'After the linking verb "Be", we need an adjective describing the person ("you").',
    members: [
      FamilyWordOption(
        word: 'careful',
        partOfSpeech: 'Adjective',
        isCorrectInExample: true,
        reason:
            'Fits after "Be". Suffix -ful creates an adjective meaning "full of care".',
        ownExample: 'Please be careful with those glass plates.',
      ),
      FamilyWordOption(
        word: 'carefully',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'Use "carefully" with an action verb ("Cross carefully"), not directly after "Be".',
        ownExample: 'She crossed the busy road carefully.',
      ),
      FamilyWordOption(
        word: 'care',
        partOfSpeech: 'Noun / Verb',
        isCorrectInExample: false,
        reason:
            'As a noun or verb, "Be care" is ungrammatical; we need an adjective after "Be".',
        ownExample: 'Handle the package with care.',
      ),
      FamilyWordOption(
        word: 'carelessness',
        partOfSpeech: 'Noun (opposite)',
        isCorrectInExample: false,
        reason:
            'A noun meaning lack of care — wrong grammatical category after "Be" and wrong meaning.',
        ownExample: 'Carelessness often leads to spelling errors.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'enjoy',
    coreMeaning: 'take pleasure in something',
    targetCategory: WordCategory.adjective,
    affix: '-able',
    exampleSentence: 'The trip to the museum was very ______.',
    correctWord: 'enjoyable',
    whyThisWord:
        'After "was very", we need an adjective describing "The trip".',
    members: [
      FamilyWordOption(
        word: 'enjoyable',
        partOfSpeech: 'Adjective',
        isCorrectInExample: true,
        reason:
            'Fits after "was very". Suffix -able turns the verb "enjoy" into an adjective.',
        ownExample: 'We had an enjoyable afternoon at the park.',
      ),
      FamilyWordOption(
        word: 'enjoyment',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            '"Very" modifies adjectives or adverbs, not nouns like "enjoyment".',
        ownExample: 'Reading brings her great enjoyment.',
      ),
      FamilyWordOption(
        word: 'enjoy',
        partOfSpeech: 'Verb',
        isCorrectInExample: false,
        reason:
            'A verb cannot follow "was very" to describe the trip.',
        ownExample: 'Did you enjoy the trip to the museum?',
      ),
      FamilyWordOption(
        word: 'enjoyably',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'Adverbs describe actions ("spent the day enjoyably"), not a noun after "was".',
        ownExample: 'The evening passed very enjoyably.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'possible',
    coreMeaning: 'able to happen or be done',
    targetCategory: WordCategory.adjective,
    affix: 'im-',
    exampleSentence: 'It is ______ to finish this puzzle in one minute.',
    correctWord: 'impossible',
    whyThisWord:
        'After "It is", we need an adjective. Finishing a whole puzzle in one minute is not possible, so we add im-.',
    members: [
      FamilyWordOption(
        word: 'impossible',
        partOfSpeech: 'Adjective (opposite)',
        isCorrectInExample: true,
        reason:
            'Prefix im- keeps the word an adjective while reversing its meaning to "not possible".',
        ownExample: 'Climbing that steep wall without ropes is impossible.',
      ),
      FamilyWordOption(
        word: 'possibly',
        partOfSpeech: 'Adverb',
        isCorrectInExample: false,
        reason:
            'An adverb cannot follow "It is ______ to finish" in place of the adjective.',
        ownExample: 'Could you possibly help me carry this?',
      ),
      FamilyWordOption(
        word: 'possibility',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A countable noun needs an article ("It is a possibility"), and the structure "It is ______ to..." calls for an adjective.',
        ownExample: 'Rain tomorrow is a real possibility.',
      ),
      FamilyWordOption(
        word: 'impossibly',
        partOfSpeech: 'Adverb (opposite)',
        isCorrectInExample: false,
        reason:
            'Modifies an adjective or verb ("impossibly difficult"), not the slot right after "It is".',
        ownExample: 'The exam felt impossibly hard.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'happy',
    coreMeaning: 'feeling glad and pleased',
    targetCategory: WordCategory.adverb,
    affix: '-ly',
    exampleSentence: 'She smiled ______ when she saw the gift.',
    correctWord: 'happily',
    whyThisWord:
        'The gap tells us HOW she smiled (modifying the verb "smiled"), so we need an adverb.',
    members: [
      FamilyWordOption(
        word: 'happily',
        partOfSpeech: 'Adverb',
        isCorrectInExample: true,
        reason:
            'Modifies the verb "smiled". Suffix -ly turns "happy" into an adverb (changing -y to -i).',
        ownExample: 'The children played happily in the garden.',
      ),
      FamilyWordOption(
        word: 'happiness',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A noun names a feeling, but it cannot describe how someone performed the verb "smiled".',
        ownExample: 'Her eyes shone with happiness.',
      ),
      FamilyWordOption(
        word: 'happy',
        partOfSpeech: 'Adjective',
        isCorrectInExample: false,
        reason:
            'Adjectives describe nouns ("She was happy"), whereas "smiled" is an action verb needing an adverb.',
        ownExample: 'She looked happy when she saw the gift.',
      ),
      FamilyWordOption(
        word: 'unhappy',
        partOfSpeech: 'Adjective (opposite)',
        isCorrectInExample: false,
        reason:
            'Wrong grammatical category (adjective, not adverb) and opposite meaning.',
        ownExample: 'He seemed unhappy with the delay.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'quick',
    coreMeaning: 'fast, taking little time',
    targetCategory: WordCategory.adverb,
    affix: '-ly',
    exampleSentence: 'The rabbit ran ______ across the field.',
    correctWord: 'quickly',
    whyThisWord:
        'The word tells us HOW the rabbit ran, modifying the action verb "ran".',
    members: [
      FamilyWordOption(
        word: 'quickly',
        partOfSpeech: 'Adverb',
        isCorrectInExample: true,
        reason:
            'Modifies the verb "ran". Suffix -ly forms the adverb from the adjective "quick".',
        ownExample: 'Please reply quickly so we can book the tickets.',
      ),
      FamilyWordOption(
        word: 'quickness',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A noun names the quality of speed; it cannot modify the verb "ran" directly.',
        ownExample: 'We were amazed by the quickness of her reaction.',
      ),
      FamilyWordOption(
        word: 'quicken',
        partOfSpeech: 'Verb',
        isCorrectInExample: false,
        reason:
            'You cannot place a second main verb "quicken" right after "ran".',
        ownExample: 'We had to quicken our pace before dark.',
      ),
      FamilyWordOption(
        word: 'quickest',
        partOfSpeech: 'Superlative adjective',
        isCorrectInExample: false,
        reason:
            'Describes a noun ("the quickest route"), not how the rabbit ran.',
        ownExample: 'Taking the train is the quickest way.',
      ),
    ],
  ),
  WordFamilyStudy(
    baseWord: 'clear',
    coreMeaning: 'easy to see, hear or understand',
    targetCategory: WordCategory.adverb,
    affix: '-ly',
    exampleSentence: 'Please speak ______ so everyone can hear you.',
    correctWord: 'clearly',
    whyThisWord:
        'Describes HOW to perform the action "speak", so an adverb is required.',
    members: [
      FamilyWordOption(
        word: 'clearly',
        partOfSpeech: 'Adverb',
        isCorrectInExample: true,
        reason:
            'Modifies the verb "speak". Suffix -ly turns the adjective "clear" into an adverb.',
        ownExample: 'Write your name clearly at the top of the page.',
      ),
      FamilyWordOption(
        word: 'clearness',
        partOfSpeech: 'Noun',
        isCorrectInExample: false,
        reason:
            'A noun cannot describe how an action verb like "speak" is done.',
        ownExample: 'The clearness of the water let us see the fish.',
      ),
      FamilyWordOption(
        word: 'clarify',
        partOfSpeech: 'Verb',
        isCorrectInExample: false,
        reason:
            '"Clarify" is a verb ("clarify the point"), so it cannot follow "speak" to describe how you speak.',
        ownExample: 'Could you clarify what you meant?',
      ),
      FamilyWordOption(
        word: 'unclear',
        partOfSpeech: 'Adjective (opposite)',
        isCorrectInExample: false,
        reason:
            'Both an adjective (wrong category after "speak") and the opposite meaning.',
        ownExample: 'The instructions on the box were unclear.',
      ),
    ],
  ),
];

/// Looks up the word-family study matching a quiz [baseWord].
WordFamilyStudy? findWordFamilyByBaseWord(String baseWord) {
  for (final study in wordFamilyStudies) {
    if (study.baseWord == baseWord) return study;
  }
  return null;
}
