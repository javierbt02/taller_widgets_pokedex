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
import '../services/poke_service.dart';
import '../models/pokemon.dart';

// ── Colores del tema Pokédex ──────────────────────────────────────────────────
const kPokeRed = Color(0xFFCC0000);
const kPokeYellow = Color(0xFFFFCC00);
const kBgDark = Color(0xFF1A1A2E);
const kCardBg = Color(0xFF16213E);
const kTextLight = Color(0xFFE0E0E0);
const kTextMuted = Color(0xFF9E9E9E);

class PokemonDetailScreen extends StatefulWidget {
  final String idONombre; // ← Cambio: recibe String en lugar de PokemonData

  const PokemonDetailScreen({super.key, required this.idONombre});

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  late Future<Pokemon> _pokemonFuture;
  final PokeService _pokeService = PokeService();

  @override
  void initState() {
    super.initState();
    _cargarPokemon();
  }

  void _cargarPokemon() {
    _pokemonFuture = _pokeService.obtenerPokemon(widget.idONombre);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // =============================================================
      // FASE 2 — Scaffold + AppBar
      // =============================================================
      // AppBar configurado:
      // - title: 'Pokédex' en blanco y negrita
      // - actions: IconButton con Icons.favorite_border
      // - centerTitle: true
      appBar: AppBar(
        title: const Text(
          'Pokédex',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      // PISTA AppBar:
      // AppBar(
      //   title: const Text('Pokédex',
      //     style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      //   centerTitle: true,
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.favorite_border, color: Colors.white),
      //       onPressed: () {},
      //     ),
      //   ],
      // )

      // =============================================================
      // FASE 8 — FutureBuilder para manejar estados de carga/error/éxito
      // =============================================================
      body: FutureBuilder<Pokemon>(
        future: _pokemonFuture,
        builder: (context, snapshot) {
          // Estado 1: Cargando
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: kPokeYellow),
                  SizedBox(height: 16),
                  Text(
                    'Buscando Pokémon...',
                    style: TextStyle(color: kTextMuted),
                  ),
                ],
              ),
            );
          }

          // Estado 2: Error
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.pest_control_outlined,
                    size: 80,
                    color: kTextMuted,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '❌ ${snapshot.error}',
                    style: const TextStyle(
                      color: kTextLight,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _cargarPokemon();
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('REINTENTAR'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPokeRed,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      '← VOLVER A BUSCAR',
                      style: TextStyle(color: kTextMuted),
                    ),
                  ),
                ],
              ),
            );
          }

          // Estado 3: Datos cargados exitosamente
          if (snapshot.hasData) {
            final pokemon = snapshot.data!;

            // =============================================================
            // FASE 7 — Scroll + integración completa
            // =============================================================
            // Envuelve el Column del body en un SingleChildScrollView
            return SingleChildScrollView(
              child: Column(
                children: [
                  // =========================================================
                  // FASE 3 — Image: mostrar la imagen del Pokémon
                  // =========================================================
                  // Imagen del Pokémon desde URL
                  // - url: pokemon.imageUrl
                  // - height: 220
                  // - fit: BoxFit.contain
                  // - loadingBuilder: muestra CircularProgressIndicator mientras carga
                  // - errorBuilder: muestra Icon(Icons.catching_pokemon) si falla
                  Image.network(
                    pokemon.imageUrl,
                    height: 220,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const SizedBox(
                        height: 220,
                        child: Center(
                          child: CircularProgressIndicator(color: kPokeYellow),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stack) => const Icon(
                      Icons.catching_pokemon,
                      size: 80,
                      color: kPokeYellow,
                    ),
                  ),
                  // PISTA Image.network con loadingBuilder:
                  //
                  // Image.network(
                  //   pokemon.imageUrl,
                  //   height: 220,
                  //   fit: BoxFit.contain,
                  //   loadingBuilder: (context, child, progress) {
                  //     if (progress == null) return child;
                  //     return const SizedBox(
                  //       height: 220,
                  //       child: Center(child: CircularProgressIndicator(color: kPokeYellow)),
                  //     );
                  //   },
                  //   errorBuilder: (context, error, stack) =>
                  //     const Icon(Icons.catching_pokemon, size: 80, color: kPokeYellow),
                  // )

                  // =========================================================
                  // FASE 4 — Padding + Text: nombre e ID
                  // =========================================================
                  // Agrega debajo de la imagen, dentro del Column
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // FASE 4a: ID con formato '#025'
                        Text(
                          '#${pokemon.id.toString().padLeft(3, '0')}',
                          style: const TextStyle(
                            color: kTextMuted,
                            fontSize: 14,
                          ),
                        ),

                        // FASE 4b: nombre en mayúsculas
                        Text(
                          pokemon.name.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: kTextLight,
                          ),
                        ),

                        // FASE 4c: tipos como Chips (implementado en Fase 6)
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: pokemon.types
                              .map((type) => _TypeChip(type: type))
                              .toList(),
                        ),

                        // =====================================================
                        // FASE 5 — Container: tarjeta de estadísticas
                        // =====================================================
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
                              // FASE 5a: fila de datos básicos (altura, peso, XP)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  _InfoItem(
                                    label: 'ALTURA',
                                    value: '${pokemon.height / 10} m',
                                    icon: Icons.straighten,
                                  ),
                                  _InfoItem(
                                    label: 'PESO',
                                    value: '${pokemon.weight / 10} kg',
                                    icon: Icons.monitor_weight,
                                  ),
                                  _InfoItem(
                                    label: 'XP BASE',
                                    value: pokemon.base_experience.toString(),
                                    icon: Icons.star,
                                  ),
                                ],
                              ),

                              // FASE 5b: separador
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: Divider(color: Colors.white12),
                              ),

                              // FASE 5c: sección de stats
                              const Text(
                                'ESTADÍSTICAS BASE',
                                style: TextStyle(
                                  color: kTextMuted,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Lista de barras de estadísticas
                              ...pokemon.statsMap.map((stat) => _StatBar(
                                    name: stat['name'] as String,
                                    value: stat['value'] as int,
                                  )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// FASE 6 — Widgets Personalizados
// ─────────────────────────────────────────────────────────────────────────────

// Widget 1: _TypeChip - Muestra el tipo del Pokémon como pastilla de color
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
      case 'poison':
        return Colors.purple;
      case 'ground':
        return Colors.brown;
      case 'flying':
        return Colors.lightBlue;
      case 'bug':
        return Colors.lime;
      case 'rock':
        return Colors.grey.shade600;
      case 'ghost':
        return Colors.indigo;
      case 'dragon':
        return Colors.orange;
      case 'dark':
        return Colors.grey.shade800;
      case 'steel':
        return Colors.blueGrey;
      case 'fairy':
        return Colors.pink.shade200;
      case 'fighting':
        return Colors.red.shade900;
      case 'ice':
        return Colors.cyan;
      default:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _colorForType(type),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        type.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

// Widget 2: _InfoItem - Muestra un dato con etiqueta arriba y valor abajo
class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _InfoItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: kPokeYellow, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: kTextLight,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: kTextMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// Widget 3: _StatBar - Muestra nombre, barra de progreso y valor numérico
class _StatBar extends StatelessWidget {
  final String name;
  final int value;
  const _StatBar({required this.name, required this.value});

  Color _barColor() {
    if (value >= 80) return Colors.green;
    if (value >= 50) return Colors.amber;
    return Colors.redAccent;
  }

  String _displayName() {
    switch (name.toLowerCase()) {
      case 'hp':
        return 'HP';
      case 'attack':
        return 'ATAQUE';
      case 'defense':
        return 'DEFENSA';
      case 'special-attack':
        return 'ATAQUE ESP.';
      case 'special-defense':
        return 'DEFENSA ESP.';
      case 'speed':
        return 'VELOCIDAD';
      default:
        return name.toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double maxStat = 255.0; // Máximo valor posible en Pokémon
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _displayName(),
                style: const TextStyle(
                  color: kTextMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value.toString(),
                style: const TextStyle(
                  color: kTextLight,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / maxStat,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation(_barColor()),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// FASE 8 (RETO) — HomeScreen (Pantalla de inicio para buscar Pokémon)
// ─────────────────────────────────────────────────────────────────────────────
// La pantalla de inicio tiene un TextField para escribir el nombre
// y un botón que navega a PokemonDetailScreen con Navigator.push()
// ─────────────────────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _buscarPokemon() {
    final busqueda = _searchController.text.trim().toLowerCase();
    if (busqueda.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ ¡Escribe un nombre o número de Pokémon!'),
          backgroundColor: kPokeRed,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PokemonDetailScreen(idONombre: busqueda),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 204, 0, 0),
      appBar: AppBar(
        title: const Text(
          'Pokédex',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: kPokeRed,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search,
              size: 80,
              color: kPokeYellow,
            ),
            const SizedBox(height: 20),
            const Text(
              'Busca tu Pokémon',
              style: TextStyle(
                color: kTextLight,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            TextField(
              controller: _searchController,
              style: const TextStyle(
                  color: Color.fromARGB(255, 65, 65, 65), fontSize: 16),
              decoration: InputDecoration(
                hintText: 'pikachu, charizard, 25',
                hintStyle: const TextStyle(
                    color: Color.fromARGB(255, 65, 65, 65), fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: kPokeYellow),
                filled: true,
                fillColor: const Color.fromARGB(255, 255, 255, 255),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: kPokeYellow, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _buscarPokemon(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _buscarPokemon,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPokeYellow,
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'BUSCAR',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
