// lib/screens/pokemon_detail_screen.dart
//
// TALLER — Pantalla de Detalle Pokémon
// ─────────────────────────────────────────────────────────────────────────────
// Construirás esta pantalla paso a paso, fase por fase.
// Cada fase introduce un widget nuevo sobre lo que ya existe.
//
// Para correr el proyecto:
//   flutter run
//
// Al terminar todas las fases, la pantalla se verá así:
//
//   ╔══════════════════════════════════╗
//   ║  AppBar: "Pokédex"  [← back]    ║
//   ╠══════════════════════════════════╣
//   ║                                  ║
//   ║         [imagen del poke]        ║
//   ║                                  ║
//   ║   ┌──────────────────────────┐   ║
//   ║   │ #025                     │   ║
//   ║   │ PIKACHU          ⚡electric│   ║
//   ║   │                          │   ║
//   ║   │ Altura: 0.4m             │   ║
//   ║   │ Peso:   6.0kg            │   ║
//   ║   │ XP base: 112             │   ║
//   ║   │                          │   ║
//   ║   │ ── Stats ──              │   ║
//   ║   │ hp      ████████░░ 35    │   ║
//   ║   │ attack  █████████░ 55    │   ║
//   ║   └──────────────────────────┘   ║
//   ║                                  ║
//   ╚══════════════════════════════════╝
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';

// ── Colores del tema Pokédex ──────────────────────────────────────────────────
const kPokeRed = Color(0xFFCC0000);
const kPokeYellow = Color(0xFFFFCC00);
const kBgDark = Color(0xFF1A1A2E);
const kCardBg = Color(0xFF16213E);
const kTextLight = Color(0xFFE0E0E0);
const kTextMuted = Color(0xFF9E9E9E);

// ── Modelo de datos. Si completaste el taller de Dart, puedes importar tu Pokemon class aquí.

class PokemonData {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final double height; // en metros
  final double weight; // en kg
  final int baseXp;
  final List<Map<String, dynamic>> stats;

  const PokemonData({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.height,
    required this.weight,
    required this.baseXp,
    required this.stats,
  });
}

// Datos de prueba — reemplaza con tu integración de la API en la Fase final

const kPikachuData = PokemonData(
  id: 25,
  name: 'pikachu',
  imageUrl:
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/25.png',
  types: ['electric'],
  height: 0.4,
  weight: 6.0,
  baseXp: 112,
  stats: [
    {'name': 'hp', 'value': 35},
    {'name': 'attack', 'value': 55},
    {'name': 'defense', 'value': 40},
    {'name': 'speed', 'value': 50},
  ],
);

class PokemonDetailScreen extends StatelessWidget {
  final PokemonData pokemon;
  const PokemonDetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: kPokeRed,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Imagen del Pokémon
            Image.network(
              pokemon.imageUrl,
              height: 220,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const SizedBox(
                  height: 220,
                  child: Center(
                      child: CircularProgressIndicator(color: kPokeYellow)),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error, size: 50, color: Colors.red);
              },
            ),

            // Padding con la información del Pokémon
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // FASE 2: ID del Pokémon
                  Text(
                    '#${pokemon.id.toString().padLeft(3, '0')}',
                    style: const TextStyle(color: kTextMuted, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  
                  // FASE 3: Nombre y tipos
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          pokemon.name.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: kTextLight,
                          ),
                        ),
                      ),
                      // FASE 6 - Widget 1: TypeChip
                      Wrap(
                        spacing: 8,
                        children: pokemon.types
                            .map((type) => _TypeChip(type: type))
                            .toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // FASE 4 y 5: Tarjeta de información con Stats
            Container(
              margin: const EdgeInsets.all(24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kCardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // FASE 4 - Datos principales del Pokémon (Info Items)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _InfoItem(label: 'Altura', value: '${pokemon.height}m'),
                      _InfoItem(label: 'Peso', value: '${pokemon.weight}kg'),
                      _InfoItem(label: 'XP base', value: '${pokemon.baseXp}'),
                    ],
                  ),
                  
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(color: Colors.white12),
                  ),
                  
                  // FASE 5 - Stats con barras de progreso
                  const Text(
                    'Stats',
                    style: TextStyle(
                      color: kTextMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // FASE 6 - Widget 3: StatBar para cada estadística
                  ...pokemon.stats.map((stat) => _StatBar(
                    name: stat['name'] as String,
                    value: stat['value'] as int,
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// FASE 6 — Widgets Personalizados
// ─────────────────────────────────────────────────────────────────────────────

// ── Widget 1: _TypeChip ───────────────────────────────────────────────────────
// Muestra el tipo del Pokémon como una pastilla de color.
// Uso: _TypeChip(type: 'electric')
// Salida visual:  ⚡ electric  (fondo amarillo, texto oscuro)
//
// Colores sugeridos por tipo:
//   fire     → Colors.deepOrange
//   water    → Colors.blue
//   electric → Colors.amber
//   grass    → Colors.green
//   psychic  → Colors.pink
//   normal   → Colors.grey
//   (default → Colors.purple)

class _TypeChip extends StatelessWidget {
  final String type;
  const _TypeChip({required this.type});

  Color _colorForType(String type) {
    switch (type.toLowerCase()) {
      case 'fire':
        return Colors.deepOrange;
      case 'water':
        return Colors.blue;
      case 'electric':
        return Colors.amber;
      case 'grass':
        return Colors.green;
      case 'psychic':
        return Colors.pink;
      case 'normal':
        return Colors.grey;
      default:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: _colorForType(type),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icono según el tipo
          Icon(
            _getIconForType(type),
            size: 14,
            color: Colors.black87,
          ),
          const SizedBox(width: 4),
          Text(
            type,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type.toLowerCase()) {
      case 'fire':
        return Icons.local_fire_department;
      case 'water':
        return Icons.water_drop;
      case 'electric':
        return Icons.flash_on;
      case 'grass':
        return Icons.grass;
      case 'psychic':
        return Icons.psychology;
      default:
        return Icons.circle;
    }
  }
}

// ── Widget 2: _InfoItem ────────────────────────────────────────────────────────
// Muestra un dato con su etiqueta arriba y valor abajo.
// Uso: _InfoItem(label: 'Altura', value: '0.4m')
// Salida visual:
//   Altura        ← label pequeño gris
//   0.4m          ← value grande blanco

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: kTextMuted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextLight,
          ),
        ),
      ],
    );
  }
}

// ── Widget 3: _StatBar ────────────────────────────────────────────────────────
// Muestra el nombre de un stat + una barra de progreso + el valor numérico.
// Uso: _StatBar(name: 'hp', value: 35)
// Salida visual:
//   hp    ████████░░░░░░░░  35

class _StatBar extends StatelessWidget {
  final String name;
  final int value;
  const _StatBar({required this.name, required this.value});

  Color _barColor() {
    if (value >= 80) return Colors.green;
    if (value >= 50) return Colors.amber;
    return Colors.redAccent;
  }

  String _formatStatName(String name) {
    switch (name.toLowerCase()) {
      case 'hp':
        return 'HP';
      case 'attack':
        return 'ATK';
      case 'defense':
        return 'DEF';
      case 'special-attack':
        return 'SP.ATK';
      case 'special-defense':
        return 'SP.DEF';
      case 'speed':
        return 'SPD';
      default:
        return name.toUpperCase().substring(0, 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(
              _formatStatName(name),
              style: const TextStyle(
                color: kTextMuted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: value / 150, // normalizar sobre 150 (max stat razonable)
                backgroundColor: Colors.white12,
                valueColor: AlwaysStoppedAnimation(_barColor()),
                minHeight: 8,
              ),
            ),
          ),
          
          const SizedBox(width: 8),
          
          SizedBox(
            width: 35,
            child: Text(
              value.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: kTextLight,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}