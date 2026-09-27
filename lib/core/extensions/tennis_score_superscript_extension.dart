extension TennisScoreSuperscriptExtension on String {
  static const Map<String, String> _superscripts = {
    '0': '⁰',
    '1': '¹',
    '2': '²',
    '3': '³',
    '4': '⁴',
    '5': '⁵',
    '6': '⁶',
    '7': '⁷',
    '8': '⁸',
    '9': '⁹',
  };

  /// Converts decimal tiebreaks like "6.6" -> "6⁶" or "7.5*" -> "7⁵*"
  String toTieBreakScore() {
    if (!contains('.')) return this;

    final parts = split('.');
    if (parts.length != 2) return this;

    final basePart = parts[0];
    final tieBreakPart = parts[1];

    // Preserves asterisk '*' if it is currently a live serving set indicator
    final hasAsterisk = tieBreakPart.contains('*');
    final cleanTiebreak = tieBreakPart.replaceAll('*', '');

    final superscriptDigits = cleanTiebreak.split('').map((char) {
      return _superscripts[char] ?? char;
    }).join();

    return '$basePart$superscriptDigits${hasAsterisk ? '*' : ''}';
  }
}
