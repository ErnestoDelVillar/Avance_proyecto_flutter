import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/pokemon.dart';

/// Catálogo leído de la base local. La pantalla solo observa este provider.
final catalogProvider = StreamProvider<List<Pokemon>>((ref) {
  return ref.watch(pokemonRepositoryProvider).watchCatalog();
});

/// Lanza la sincronización en segundo plano (no bloquea la interfaz).
/// Devuelve null si salió bien o el Failure si falló. Nunca lanza,
/// así el estado «falló» es un dato normal y no un error de Riverpod.
final catalogSyncProvider = FutureProvider<Failure?>((ref) async {
  try {
    await ref.watch(pokemonRepositoryProvider).syncCatalogFromRemote();
    return null;
  } on Failure catch (failure) {
    return failure;
  }
});
