import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../theme/pc_colors.dart';

/// Indicador global de conexión.
/// Por ahora solo detecta si hay red.
class ConnectionIndicator extends StatefulWidget {
  const ConnectionIndicator({super.key});

  @override
  State<ConnectionIndicator> createState() => _ConnectionIndicatorState();
}

class _ConnectionIndicatorState extends State<ConnectionIndicator> {
  late final Stream<List<ConnectivityResult>> _network = _watchNetwork();

  /// Emite el estado actual de la red y luego cada cambio.
  Stream<List<ConnectivityResult>> _watchNetwork() async* {
    final connectivity = Connectivity();
    yield await connectivity.checkConnectivity();
    yield* connectivity.onConnectivityChanged;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ConnectivityResult>>(
      stream: _network,
      builder: (context, snapshot) {
        final results = snapshot.data;

        final IconData icon;
        final String text;
        final Color color;
        if (results == null) {
          icon = Icons.sync;
          text = 'Comprobando conexión…';
          color = PcColors.slot;
        } else if (results.any((r) => r != ConnectivityResult.none)) {
          icon = Icons.wifi;
          text = 'En línea';
          color = PcColors.slotSelected;
        } else {
          icon = Icons.wifi_off;
          text = 'Sin conexión · mostrando datos guardados';
          color = const Color(0xFFFFE9B8);
        }

        return Semantics(
          liveRegion: true,
          container: true,
          label: 'Estado de conexión: $text',
          child: ExcludeSemantics(
            child: Material(
              color: color,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      Icon(icon, size: 18, color: PcColors.ink),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          text,
                          style: const TextStyle(
                            color: PcColors.ink,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
