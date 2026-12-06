/// '25' → '#025'
String formatDexNumber(int number) => '#${number.toString().padLeft(3, '0')}';

/// 'mr-mime' → 'Mr Mime'
String formatPokemonName(String raw) {
  return raw
      .split('-')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');
}
