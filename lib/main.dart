// lib/main.dart
//
// Punto de entrada del taller.
// Reemplaza este archivo con el código de la Fase 1 del README.

import 'package:flutter/material.dart';
import 'screens/pokemon_detail_screen.dart';

const kPokeRed = Color(0xFFCC0000);
const kPokeYellow = Color(0xFFFFCC00);
const kBgDark = Color(0xFF1A1A2E);
const kCardBg = Color(0xFF16213E);
const kTextLight = Color(0xFFE0E0E0);
const kTextMuted = Color(0xFF9E9E9E);

void main() => runApp(const PokedexApp());

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kBgDark,
        appBarTheme: const AppBarTheme(
          backgroundColor: kPokeRed,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(), // ← Cambio: usar HomeScreen
    );
  }
}
