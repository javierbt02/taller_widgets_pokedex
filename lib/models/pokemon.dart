class PokemonStat {
  final String nombre;
  final int valor;

  PokemonStat(this.nombre, this.valor);
}

class Pokemon {
  late int _id;
  late String _name;
  late int _height;
  late int _weight;
  late int _base_experience;
  late List<String> _types;
  late List<PokemonStat> _stats;
  late List<String> _abilities;

  int get id => _id;
  String get name => _name;
  int get height => _height;
  int get weight => _weight;
  int get base_experience => _base_experience;
  List<String> get types => _types;
  List<PokemonStat> get stats => _stats;
  List<String> get abilities => _abilities;

  Pokemon.fromJson(Map<String, dynamic> json) {
    _name = json['name'];
    _id = json['id'];
    _height = json['height'];
    _weight = json['weight'];
    _base_experience = json['base_experience'];

    _types = (json['types'] as List)
        .map((t) => t['type']['name'] as String)
        .toList();

    _stats = (json['stats'] as List)
        .map((s) => PokemonStat(
              s['stat']['name'] as String,
              s['base_stat'] as int,
            ))
        .toList();

    _abilities = (json['abilities'] as List)
        .map((a) => a['ability']['name'] as String)
        .toList();
  }

  String get imageUrl =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$_id.png';

  List<Map<String, dynamic>> get statsMap =>
      _stats.map((s) => {'name': s.nombre, 'value': s.valor}).toList();
}
