import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  // La app abre de inmediato (OF-03): la sincronización arranca después,
  // desde la pantalla, en segundo plano.
  runApp(const ProviderScope(child: PokedexApp()));
}
