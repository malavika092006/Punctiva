import '../models/punctuation_rule.dart';

const List<PunctuationRule> punctuationRulesData = [
  PunctuationRule(
    id: 'period',
    symbol: '.',
    name: 'Period',
    category: 'End Marks',
    shortSummary: 'Ends complete declarative sentences and common abbreviations.',
    explanation:
        'A period signals the end of a statement or gentle command. It also appears in standard abbreviations such as Dr., Mr., e.g., and i.e. Never stack a second period if a sentence already ends with an abbreviation.',
    examples: [
      ExamplePair(
        incorrect: 'She finished her essay before dinner',
        correct: 'She finished her essay before dinner.',
        note: 'Complete statements need a closing period.',
      ),
      ExamplePair(
        incorrect: 'We met Dr. Patel at 5 p.m..',
        correct: 'We met Dr. Patel at 5 p.m.',
        note: 'Use only one period when an abbreviation ends the sentence.',
      ),
    ],
    commonMistakes: [
      'Creating a run-on sentence by joining two statements with no period.',
      'Adding an extra period after p.m. or etc. at the end of a sentence.',
    ],
  ),
  PunctuationRule(
    id: 'comma',
    symbol: ',',
    name: 'Comma',
    category: 'Pauses & Lists',
    shortSummary: 'Separates items, introductory phrases, and joined clauses.',
    explanation:
        'Use commas to separate three or more items in a series, after introductory words or phrases, around non-essential details, and before coordinating conjunctions (for, and, nor, but, or, yet, so) that join two independent clauses.',
    examples: [
      ExamplePair(
        incorrect: 'After the rain stopped we walked outside.',
        correct: 'After the rain stopped, we walked outside.',
        note: 'Place a comma after an introductory dependent clause.',
      ),
      ExamplePair(
        incorrect: 'I bought apples oranges and pears.',
        correct: 'I bought apples, oranges, and pears.',
        note: 'Separate items in a list with commas.',
      ),
    ],
    commonMistakes: [
      'Comma splice: joining two full sentences with only a comma.',
      'Putting a single comma between the subject and its verb.',
    ],
  ),
  PunctuationRule(
    id: 'semicolon',
    symbol: ';',
    name: 'Semicolon',
    category: 'Connectors',
    shortSummary: 'Links two closely related independent clauses without a conjunction.',
    explanation:
        'A semicolon bridges two complete sentences whose ideas belong closely together. It also separates list items that already contain commas, preventing confusion.',
    examples: [
      ExamplePair(
        incorrect: 'The train was late, we missed the opening act.',
        correct: 'The train was late; we missed the opening act.',
        note: 'Use a semicolon (not a lone comma) between two independent clauses.',
      ),
      ExamplePair(
        incorrect: 'We visited Austin, Texas, Portland, Oregon, and Miami, Florida.',
        correct: 'We visited Austin, Texas; Portland, Oregon; and Miami, Florida.',
        note: 'Semicolons clarify complex lists with internal commas.',
      ),
    ],
    commonMistakes: [
      'Using a semicolon where a colon belongs before a simple list.',
      'Using a semicolon before a sentence fragment.',
    ],
  ),
  PunctuationRule(
    id: 'colon',
    symbol: ':',
    name: 'Colon',
    category: 'Connectors',
    shortSummary: 'Introduces a list, explanation, quote, or key emphasis.',
    explanation:
        'A colon announces what follows—such as a list, an explanation, or a dramatic reveal. The words before the colon should normally form a complete sentence.',
    examples: [
      ExamplePair(
        incorrect: 'Bring three items: a notebook, a pen and your ID.',
        correct: 'Bring three items: a notebook, a pen, and your ID.',
        note: 'A complete clause introduces the list cleanly.',
      ),
      ExamplePair(
        incorrect: 'My favorite foods are: pasta, tacos, and soup.',
        correct: 'My favorite foods are pasta, tacos, and soup.',
        note: 'Do not place a colon right after a linking verb like "are".',
      ),
    ],
    commonMistakes: [
      'Placing a colon after "such as", "including", or "are".',
      'Capitalizing a short list fragment after a colon unnecessarily.',
    ],
  ),
  PunctuationRule(
    id: 'question_mark',
    symbol: '?',
    name: 'Question Mark',
    category: 'End Marks',
    shortSummary: 'Closes direct questions and polite interrogative requests.',
    explanation:
        'Place a question mark at the end of a direct question. Indirect questions—sentences that merely report that a question was asked—take a period instead.',
    examples: [
      ExamplePair(
        incorrect: 'Where did you leave the keys.',
        correct: 'Where did you leave the keys?',
        note: 'Direct questions always end with a question mark.',
      ),
      ExamplePair(
        incorrect: 'She asked where the library was?',
        correct: 'She asked where the library was.',
        note: 'Indirect questions are statements, so use a period.',
      ),
    ],
    commonMistakes: [
      'Ending an indirect question with a question mark.',
      'Using multiple question marks (???) in formal writing.',
    ],
  ),
  PunctuationRule(
    id: 'exclamation',
    symbol: '!',
    name: 'Exclamation Mark',
    category: 'End Marks',
    shortSummary: 'Expresses strong emotion, urgency, or sudden surprise.',
    explanation:
        'An exclamation mark adds energy, excitement, or urgency to a sentence or interjection. In essays and professional emails, use it sparingly so it keeps its impact.',
    examples: [
      ExamplePair(
        incorrect: 'Watch out for that puddle.',
        correct: 'Watch out for that puddle!',
        note: 'Urgent warnings benefit from an exclamation mark.',
      ),
      ExamplePair(
        incorrect: 'We won the match!!!',
        correct: 'We won the match!',
        note: 'One exclamation mark is stronger and cleaner than three.',
      ),
    ],
    commonMistakes: [
      'Overusing exclamation marks in formal paragraphs.',
      'Combining a comma or period immediately after an exclamation mark.',
    ],
  ),
  PunctuationRule(
    id: 'apostrophe',
    symbol: "'",
    name: 'Apostrophe',
    category: 'Quotes & Notes',
    shortSummary: 'Shows possession or marks omitted letters in contractions.',
    explanation:
        'Use apostrophes for contractions (don\'t, it\'s) and to show ownership (Maya\'s book, the students\' lounge). Never use an apostrophe to form regular plural nouns.',
    examples: [
      ExamplePair(
        incorrect: 'The dog wagged it\'s tail happily.',
        correct: 'The dog wagged its tail happily.',
        note: '"Its" is possessive; "it\'s" means "it is".',
      ),
      ExamplePair(
        incorrect: 'Two apple\'s are left in the bowl.',
        correct: 'Two apples are left in the bowl.',
        note: 'Regular plurals do not take apostrophes.',
      ),
    ],
    commonMistakes: [
      'Confusing "its" (possessive) with "it\'s" (it is).',
      'Adding an apostrophe to ordinary plural words like "books" or "1990s".',
    ],
  ),
  PunctuationRule(
    id: 'quotation_marks',
    symbol: '"',
    name: 'Quotation Marks',
    category: 'Quotes & Notes',
    shortSummary: 'Encloses direct speech, quotations, and short work titles.',
    explanation:
        'Quotation marks surround exact spoken words or quoted passages, as well as titles of short stories, articles, poems, and songs. In American English, periods and commas go inside the closing quotation mark.',
    examples: [
      ExamplePair(
        incorrect: 'She whispered, "Let us leave now".',
        correct: 'She whispered, "Let us leave now."',
        note: 'In US style, place the period inside the closing quotes.',
      ),
      ExamplePair(
        incorrect: 'He said that "he was tired."',
        correct: 'He said that he was tired.',
        note: 'Do not wrap indirect paraphrases in quotation marks.',
      ),
    ],
    commonMistakes: [
      'Forgetting the closing quotation mark after multi-sentence dialogue.',
      'Using quotation marks for emphasis instead of italics or bold text.',
    ],
  ),
  PunctuationRule(
    id: 'em_dash',
    symbol: '—',
    name: 'Em Dash',
    category: 'Pauses & Lists',
    shortSummary: 'Adds an emphatic break, aside, or dramatic twist.',
    explanation:
        'An em dash creates a sharper pause than a comma and a more conversational feel than parentheses. Use a pair to frame a dramatic interruption or a single dash to spotlight the ending.',
    examples: [
      ExamplePair(
        incorrect: 'One goal remained, winning the final.',
        correct: 'One goal remained—winning the final.',
        note: 'A single em dash highlights a dramatic conclusion.',
      ),
      ExamplePair(
        incorrect: 'My sister - the one in Madrid - is visiting soon.',
        correct: 'My sister—the one in Madrid—is visiting soon.',
        note: 'Use an em dash (—), not a lone hyphen (-), for asides.',
      ),
    ],
    commonMistakes: [
      'Typing a hyphen (-) instead of an em dash (—).',
      'Overusing em dashes in the same paragraph.',
    ],
  ),
  PunctuationRule(
    id: 'hyphen',
    symbol: '-',
    name: 'Hyphen',
    category: 'Connectors',
    shortSummary: 'Joins compound modifiers and certain prefixes cleanly.',
    explanation:
        'Hyphens bind words together into a single modifier when they come before a noun (a well-known author), spell out compound numbers (twenty-one), and clarify prefixes (re-sign vs. resign).',
    examples: [
      ExamplePair(
        incorrect: 'She is a well known journalist.',
        correct: 'She is a well-known journalist.',
        note: 'Hyphenate compound modifiers before a noun.',
      ),
      ExamplePair(
        incorrect: 'The journalist is well-known.',
        correct: 'The journalist is well known.',
        note: 'Drop the hyphen when the modifier follows the noun.',
      ),
    ],
    commonMistakes: [
      'Using a hyphen after an "-ly" adverb (e.g., "quickly-written").',
      'Confusing hyphens (-) with em dashes (—).',
    ],
  ),
  PunctuationRule(
    id: 'parentheses',
    symbol: '()',
    name: 'Parentheses',
    category: 'Quotes & Notes',
    shortSummary: 'Holds extra background info or clarifying side notes.',
    explanation:
        'Parentheses enclose optional, supplemental details that could be removed without breaking the sentence grammar. Put the sentence period outside unless a full standalone sentence sits inside.',
    examples: [
      ExamplePair(
        incorrect: 'The workshop starts at noon (bring a laptop.)',
        correct: 'The workshop starts at noon (bring a laptop).',
        note: 'When parentheses hold only a phrase, keep the period outside.',
      ),
      ExamplePair(
        incorrect: 'He arrived early. (Nobody else was there yet).',
        correct: 'He arrived early. (Nobody else was there yet.)',
        note: 'A standalone sentence inside parentheses keeps its own period.',
      ),
    ],
    commonMistakes: [
      'Putting the main sentence period inside a short parenthetical phrase.',
      'Nesting too many asides inside parentheses.',
    ],
  ),
  PunctuationRule(
    id: 'ellipsis',
    symbol: '...',
    name: 'Ellipsis',
    category: 'Pauses & Lists',
    shortSummary: 'Signals omitted words in a quote or a trailing pause.',
    explanation:
        'An ellipsis consists of exactly three dots (...). In formal writing, it shows words were removed from a quotation without changing its meaning. In creative writing, it conveys hesitation or a fading thought.',
    examples: [
      ExamplePair(
        incorrect: 'I thought I heard something.... maybe the wind.',
        correct: 'I thought I heard something... maybe the wind.',
        note: 'An ellipsis uses three dots, not four or five.',
      ),
      ExamplePair(
        incorrect: 'The report noted "costs rose .. by twelve percent."',
        correct: 'The report noted "costs rose ... by twelve percent."',
        note: 'Use three full dots to indicate omitted words.',
      ),
    ],
    commonMistakes: [
      'Adding extra dots (.... or .....) out of habit.',
      'Using ellipses instead of periods in professional emails.',
    ],
  ),
];

const List<String> dailyPunctuationTips = [
  'Read a sentence aloud: a short pause often signals a comma, while a full stop needs a period.',
  'Replace a comma splice with a period, a semicolon, or a comma plus a conjunction like "and" or "but".',
  'Remember: "it\'s" always means "it is"—use "its" (no apostrophe) for possession.',
  'A colon works best after a complete sentence introducing a list, quote, or explanation.',
  'Use one exclamation mark at a time; restraint makes your emphasis far more convincing.',
  'Hyphenate compound modifiers before a noun ("a fast-paced drill"), but drop the hyphen after it.',
  'In American English, periods and commas tuck inside closing quotation marks.',
];

const List<String> punctuationCategories = [
  'All',
  'End Marks',
  'Pauses & Lists',
  'Connectors',
  'Quotes & Notes',
];
