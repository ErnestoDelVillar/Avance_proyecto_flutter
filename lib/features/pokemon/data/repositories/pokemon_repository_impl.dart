import '../../../../core/errors/failures.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_local_datasource.dart';
import '../datasources/pokemon_remote_datasource.dart';
import '../../domain/entities/pokemon.dart';
import '../mappers/pokemon_mapper.dart';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl({
    required this.remote,
    required this.local,
    required this.spriteCache,
    this.pageSize = 50,
  });

  static const catalogSyncKey = 'pokemon_catalog';

  final PokemonRemoteDataSource remote;
  final PokemonLocalDataSource local;
  final BaseCacheManager spriteCache;
  final int pageSize;

  /// Si ya hay una sync en curso, se reutiliza (RNF-RES-03).
  Future<void>? _ongoingSync;

  /// Catálogo primero; si salió bien, descarga los sprites que falten.
  /// Si el catálogo falla, lanza el Failure y no se intenta descargar nada.
  Future<void> _runFullSync() async {
    await _runCatalogSync();
    await _downloadMissingSprites();
  }

  /// Descarga al teléfono los sprites que aún no están en disco, de 10 en 10.
  Future<void> _downloadMissingSprites() async {
    final urls = await local.getSpriteUrls();
    for (var i = 0; i < urls.length; i += 10) {
      await Future.wait(urls.skip(i).take(10).map(_downloadSprite));
    }
  }

  Future<void> _downloadSprite(String url) async {
    try {
      if (await spriteCache.getFileFromCache(url) == null) {
        await spriteCache.downloadFile(url);
      }
    } catch (_) {
      // Si un sprite falla, se reintenta en la próxima sincronización.
    }
  }

  @override
  Future<void> syncCatalogFromRemote() {
    return _ongoingSync ??= _runFullSync().whenComplete(
      () => _ongoingSync = null,
    );
  }

  Future<void> _runCatalogSync() async {
    final meta = await local.getSyncMetadata(catalogSyncKey);
    // Éxito previo: refresco completo desde 0.
    // Interrumpida o fallida: reanuda donde quedó.
    var offset = (meta == null || meta.status == 'success')
        ? 0
        : meta.nextOffset;

    await local.saveSyncState(
      catalogSyncKey,
      status: 'in_progress',
      nextOffset: offset,
    );

    try {
      while (true) {
        final page = await remote.fetchPage(limit: pageSize, offset: offset);
        offset += page.length;
        if (page.isNotEmpty) {
          await local.upsertCatalogPage(
            resourceKey: catalogSyncKey,
            page: page,
            nextOffset: offset,
          );
        }
        if (page.length < pageSize) break; // última página
      }
      await local.saveSyncState(
        catalogSyncKey,
        status: 'success',
        nextOffset: 0,
        lastSuccessAt: DateTime.now(),
      );
    } on Failure {
      // Las páginas ya guardadas son válidas y se conservan.
      await local.saveSyncState(catalogSyncKey, status: 'failed');
      rethrow;
    } catch (_) {
      await local.saveSyncState(catalogSyncKey, status: 'failed');
      throw const UnknownFailure();
    }
  }

  @override
  Stream<List<Pokemon>> watchCatalog() {
    return local.watchCatalog().map(
      (items) => [
        for (final (row, typeNames) in items)
          PokemonMapper.toEntity(row, typeNames),
      ],
    );
  }
}
