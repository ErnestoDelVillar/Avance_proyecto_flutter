/// Lo que la pantalla necesita saber de un Pokémon.
class Pokemon {
  const Pokemon({
    required this.id,
    required this.name,
    required this.nationalDexNumber,
    required this.spriteUrl,
    required this.types,
  });

  final int id;
  final String name;
  final int nationalDexNumber;
  final String spriteUrl;

  /// Nombres de tipo en orden de slot.
  final List<String> types;
}
