/// Text as people type it when searching: small letters without accents or fancy quotes.
String searchText(String text) {
  final buffer = StringBuffer();
  for (final char in text.toLowerCase().split('')) {
    buffer.write(_plain[char] ?? char);
  }
  return buffer.toString();
}

/// Moves without their numbers: `e4 e5 nf3` for `1. e4 e5 2. Nf3`.
String searchMoves(String moves) => moves
    .toLowerCase()
    .replaceAll(RegExp(r'\d+\s*\.+\s*'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

const _plain = {
  'á': 'a', 'à': 'a', 'â': 'a', 'ä': 'a', 'ã': 'a', 'å': 'a', 'ą': 'a', //
  'ç': 'c', 'ć': 'c', 'č': 'c', 'ď': 'd', 'đ': 'd',
  'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', 'ę': 'e', 'ě': 'e',
  'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i', 'ł': 'l', 'ñ': 'n', 'ń': 'n', 'ň': 'n',
  'ó': 'o', 'ò': 'o', 'ô': 'o', 'ö': 'o', 'õ': 'o', 'ø': 'o', 'ő': 'o',
  'ř': 'r', 'ś': 's', 'š': 's', 'ş': 's', 'ť': 't',
  'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u', 'ů': 'u', 'ű': 'u', 'ý': 'y',
  'ź': 'z', 'ż': 'z', 'ž': 'z', '’': "'", '‘': "'", '–': '-',
};
