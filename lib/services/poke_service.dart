import 'dart:convert';
import 'package:http/http.dart' as http;

class PokeService {
  static const String _baseUrl = 'https://pokeapi.co/api/v2';

  Future<Map<String, dynamic>> obtenerPokemon(String idONombre) async {
    final url = Uri.parse('$_baseUrl/pokemon/$idONombre');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    if (response.statusCode == 404) {
      throw Exception('Pokémon no encontrado: $idONombre');
    }

    throw Exception('Error del servidor: ${response.statusCode}');
  }
}