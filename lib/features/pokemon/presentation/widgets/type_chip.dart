import 'package:flutter/material.dart';

import '../../../../app/theme/pc_colors.dart';
import '../utils/pokemon_formatters.dart';

/// Etiqueta de tipo: texto + color de fondo claro (no depende solo del color).
class TypeChip extends StatelessWidget {
  const TypeChip({super.key, required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final style = _typeStyles[type];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: style?.color ?? PcColors.slot,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PcColors.blue),
      ),
      child: Text(
        style?.label ?? formatPokemonName(type),
        style: const TextStyle(
          color: PcColors.ink,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

typedef _TypeStyle = ({String label, Color color});

// Nombres en español y fondos claros con buen contraste con el texto oscuro.
const Map<String, _TypeStyle> _typeStyles = {
  'normal': (label: 'Normal', color: Color(0xFFE4E0D2)),
  'fire': (label: 'Fuego', color: Color(0xFFFFC9A8)),
  'water': (label: 'Agua', color: Color(0xFFBFD8FF)),
  'grass': (label: 'Planta', color: Color(0xFFC6EBB0)),
  'electric': (label: 'Eléctrico', color: Color(0xFFFFF0A0)),
  'ice': (label: 'Hielo', color: Color(0xFFCDF2F2)),
  'fighting': (label: 'Lucha', color: Color(0xFFF0B8B0)),
  'poison': (label: 'Veneno', color: Color(0xFFE2BFEA)),
  'ground': (label: 'Tierra', color: Color(0xFFEBD9A8)),
  'flying': (label: 'Volador', color: Color(0xFFD3DAF7)),
  'psychic': (label: 'Psíquico', color: Color(0xFFFFC2D9)),
  'bug': (label: 'Bicho', color: Color(0xFFDDEBA0)),
  'rock': (label: 'Roca', color: Color(0xFFD9CFA0)),
  'ghost': (label: 'Fantasma', color: Color(0xFFD2C4E6)),
  'dragon': (label: 'Dragón', color: Color(0xFFC9C0F7)),
  'dark': (label: 'Siniestro', color: Color(0xFFC9BDB5)),
  'steel': (label: 'Acero', color: Color(0xFFD3D8DF)),
  'fairy': (label: 'Hada', color: Color(0xFFF9CBE6)),
};
