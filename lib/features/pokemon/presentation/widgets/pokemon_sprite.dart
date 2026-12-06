import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/pc_colors.dart';
import '../../../../core/network/sprite_cache.dart';

/// Sprite con caché en disco y respaldo si no se puede cargar (OF-08).
class PokemonSprite extends StatelessWidget {
  const PokemonSprite({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      cacheManager: spriteCache,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.none, // conserva el aspecto pixelado
      memCacheWidth: 192, // limita el tamaño decodificado (RNF-REN-04)
      placeholder: (_, _) => const SizedBox.shrink(),
      errorWidget: (_, _, _) =>
          const Icon(Icons.catching_pokemon, color: PcColors.blueLight),
    );
  }
}
