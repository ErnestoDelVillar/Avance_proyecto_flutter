import '../entities/pokemon.dart';

abstract class PokemonRepository {
  /// Sincronización remoto → local: descarga el catálogo de PokeAPI
  /// y lo guarda en la base local. Si falla, los datos locales válidos se conservan.
  Future<void> syncCatalogFromRemote();

  /// Catálogo observable desde la base local, ordenado por número de Pokédex.
  /// Emite una lista nueva cada vez que cambian los datos guardados.
  Stream<List<Pokemon>> watchCatalog();
}
