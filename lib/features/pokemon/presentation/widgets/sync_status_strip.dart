import 'package:flutter/material.dart';

import '../../../../app/theme/pc_colors.dart';
import '../../../../core/errors/failures.dart';

/// Estado de la sincronización. Provisional: el indicador global
/// (IND-01 a IND-07) lo reemplaza en el paso 8.
class SyncStatusStrip extends StatelessWidget {
  const SyncStatusStrip({
    super.key,
    required this.syncing,
    required this.failure,
    required this.onRetry,
  });

  final bool syncing;
  final Failure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final IconData icon;
    final String text;
    if (syncing) {
      icon = Icons.sync;
      text = 'Sincronizando con PokeAPI…';
    } else if (failure != null) {
      icon = Icons.cloud_off;
      text = '${failure!.message} Mostrando datos guardados.';
    } else {
      icon = Icons.cloud_done;
      text = 'Datos actualizados.';
    }

    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: PcColors.slot,
          border: Border.all(color: PcColors.blueLight),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: PcColors.blue),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text, style: const TextStyle(color: PcColors.ink)),
            ),
            if (failure != null && !syncing)
              TextButton(onPressed: onRetry, child: const Text('Reintentar')),
          ],
        ),
      ),
    );
  }
}
