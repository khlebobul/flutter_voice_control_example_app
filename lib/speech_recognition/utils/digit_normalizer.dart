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

/// Converts spoken digit words to their numeric representation.
///
/// Examples:
///   "one one" → "11"
///   "five five" → "55"
///   "two two two two" → "2222"
///   "hello one two three world" → "hello 123 world"
String normalizeDigitWords(String text) {
  final words = text.split(RegExp(r'\s+'));
  final buffer = StringBuffer();
  bool inDigitSequence = false;

  for (final word in words) {
    final digit = _wordToDigit[word.toLowerCase()];
    if (digit != null) {
      buffer.write(digit);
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
