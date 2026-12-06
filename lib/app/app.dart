import 'package:flutter/material.dart';

import '../features/pokemon/presentation/pages/pokemon_list_page.dart';
import 'theme/pc_colors.dart';
import 'widgets/connection_indicator.dart';

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: PcColors.blue),
        scaffoldBackgroundColor: PcColors.background,
      ),
      // El indicador va en builder: queda por encima de todas las pantallas,
      // fijo y en la misma posición (IND-01).
      builder: (context, child) => Column(
        children: [
          const ConnectionIndicator(),
          Expanded(
            // El indicador ya cubre la barra de estado; se quita ese margen
            // al resto para no duplicarlo.
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: child!,
            ),
          ),
        ],
      ),
      home: const PokemonListPage(),
    );
  }
}
