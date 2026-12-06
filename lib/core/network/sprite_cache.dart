import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Caché en disco de sprites (PS-08). Misma librería que usa
/// cached_network_image, con un límite que alcanza para todo el catálogo
/// (la caché por defecto guarda 200 archivos y no cubriría los 1025).
final spriteCache = CacheManager(
  Config(
    'pokemonSprites',
    stalePeriod: const Duration(days: 365),
    maxNrOfCacheObjects: 1500,
  ),
);
