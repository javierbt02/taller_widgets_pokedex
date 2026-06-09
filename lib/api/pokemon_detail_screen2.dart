// lib/screens/pokemon_detail_screen.dart

import 'package:flutter/material.dart';
import '../services/poke_service.dart';
import '../models/pokemon.dart';

// ── Colores del tema Pokédex ──────────────────────────────────────────────────
const kPokeRed = Color(0xFFCC0000);
const kPokeYellow = Color(0xFFFFCC00);
const kBgDark = Color(0xFF1A1A2E);
const kCardBg = Color(0xFF16213E);
const kTextLight = Color(0xFFE0E0E0);
const kTextMuted = Color(0xFF9E9E9E);

// ── FASE 8: PokemonDetailScreen ahora es StatefulWidget ───────────────────────
class PokemonDetailScreen extends StatefulWidget {
  final String pokemonIdOrName; // Ahora recibe un String en lugar de PokemonData
  
  const PokemonDetailScreen({super.key, required this.pokemonIdOrName});

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  final PokeService _pokeService = PokeService();
  Pokemon? _pokemon;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _cargarPokemon();
  }

  Future<void> _cargarPokemon() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final jsonData = await _pokeService.obtenerPokemon(widget.pokemonIdOrName);
      setState(() {
        _pokemon = Pokemon.fromJson(jsonData);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  // Método para convertir los stats del modelo Pokemon a un formato compatible
  List<Map<String, dynamic>> _convertStatsToMap(List<PokemonStat> stats) {
    return stats.map((stat) => {
      'name': stat.nombre,
      'value': stat.valor,
    }).toList();
  }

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
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: kPokeYellow),
            SizedBox(height: 16),
            Text(
              'Cargando Pokémon...',
              style: TextStyle(color: kTextLight),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Error: $_errorMessage',
              style: const TextStyle(color: kTextLight),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _cargarPokemon,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPokeRed,
                foregroundColor: Colors.white,
              ),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (_pokemon == null) {
      return const Center(
        child: Text('No se encontró el Pokémon', style: TextStyle(color: kTextLight)),
      );
    }

    // Convertir height y weight de decímetros/decagramos a metros/kg
    final alturaEnMetros = _pokemon!.height / 10;
    final pesoEnKg = _pokemon!.weight / 10;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Imagen del Pokémon
          Image.network(
            'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/${_pokemon!.id}.png',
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
              return Container(
                height: 220,
                color: Colors.grey[800],
                child: const Icon(Icons.catching_pokemon, size: 80, color: Colors.grey),
              );
            },
          ),

          // Padding con la información del Pokémon
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '#${_pokemon!.id.toString().padLeft(3, '0')}',
                  style: const TextStyle(color: kTextMuted, fontSize: 14),
                ),
                const SizedBox(height: 4),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        _pokemon!.name.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: kTextLight,
                        ),
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: _pokemon!.types
                          .map((type) => _TypeChip(type: type))
                          .toList(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Tarjeta de información con Stats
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
                // Datos principales del Pokémon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _InfoItem(label: 'Altura', value: '${alturaEnMetros}m'),
                    _InfoItem(label: 'Peso', value: '${pesoEnKg}kg'),
                    _InfoItem(label: 'XP base', value: '${_pokemon!.base_experience}'),
                  ],
                ),
                
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(color: Colors.white12),
                ),
                
                // Stats con barras de progreso
                const Text(
                  'Stats',
                  style: TextStyle(
                    color: kTextMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                
                ..._pokemon!.stats.map((stat) => _StatBar(
                  name: stat.nombre,
                  value: stat.valor,
                )),
                
                const SizedBox(height: 16),
                
                // Habilidades
                const Text(
                  'Habilidades',
                  style: TextStyle(
                    color: kTextMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _pokemon!.abilities
                      .map((ability) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              ability,
                              style: const TextStyle(
                                color: kTextLight,
                                fontSize: 12,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget 1: _TypeChip ───────────────────────────────────────────────────────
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
      case 'fighting':
        return Colors.red;
      case 'flying':
        return Colors.purple;
      case 'poison':
        return Colors.deepPurple;
      case 'ground':
        return Colors.brown;
      case 'rock':
        return Colors.grey;
      case 'bug':
        return Colors.lightGreen;
      case 'ghost':
        return Colors.deepPurpleAccent;
      case 'steel':
        return Colors.blueGrey;
      case 'ice':
        return Colors.cyan;
      case 'dragon':
        return Colors.indigo;
      case 'dark':
        return Colors.grey[900]!;
      case 'fairy':
        return Colors.pinkAccent;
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
      child: Text(
        type,
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

// ── Widget 2: _InfoItem ────────────────────────────────────────────────────────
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
                value: value / 150,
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