// lib/main.dart
//
// Punto de entrada del taller.
// Reemplaza este archivo con el código de la Fase 1 del README.

import 'package:flutter/material.dart';
import 'screens/pokemon_detail_screen.dart';

void main() => runApp(const PokedexApp());

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      // TODO FASE 1: configura el ThemeData.dark() con los colores del taller
      theme: ThemeData.dark(),
      home: const PokemonDetailScreen(pokemon: kPikachuData),
    );
  }
}
