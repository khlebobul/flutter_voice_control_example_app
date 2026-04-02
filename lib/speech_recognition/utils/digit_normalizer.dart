const _wordToDigit = <String, String>{
  'zero': '0',
  'one': '1',
  'two': '2',
  'three': '3',
  'four': '4',
  'five': '5',
  'six': '6',
  'seven': '7',
  'eight': '8',
  'nine': '9',
};

final _punctuationRegExp = RegExp(r'^([^a-zA-Z0-9]*)(.+?)([^a-zA-Z0-9]*)$');
final _singleDigitRegExp = RegExp(r'^\d$');

/// Converts spoken digit words to their numeric representation.
/// Handles punctuation attached to words (e.g. "one," → "1")
/// and already-numeric single digits (e.g. "3" stays in the sequence).
///
/// Examples:
///   "one one" → "11"
///   "One, two, 3" → "123"
///   "five five" → "55"
///   "two two two two" → "2222"
///   "hello one two three world" → "hello 123 world"
String normalizeDigitWords(String text) {
  final words = text.split(RegExp(r'\s+'));
  final buffer = StringBuffer();
  bool inDigitSequence = false;

  for (final word in words) {
    final match = _punctuationRegExp.firstMatch(word);
    final core = match != null ? match.group(2)! : word;

    final digit = _wordToDigit[core.toLowerCase()];
    final isRawDigit = _singleDigitRegExp.hasMatch(core);

    if (digit != null || isRawDigit) {
      buffer.write(digit ?? core);
      inDigitSequence = true;
    } else {
      if (inDigitSequence) {
        buffer.write(' ');
        inDigitSequence = false;
      } else if (buffer.isNotEmpty) {
        buffer.write(' ');
      }
      buffer.write(word);
    }
  }

  return buffer.toString().trim();
}
