import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/animal_api.dart';

const String _apiKey = 'WD4kHL9Vkp6WHyzBVXeD/A==fUvtHTPgaYURtQqq';
const String _baseUrl = 'https://api.api-ninjas.com/v1/animals';

/// Busca lista detalhada de animais na API Ninjas.
/// Se [query] estiver vazio, retorna uma lista padrão (por exemplo "dog").
Future<List<AnimalAPI>> fetchAnimals({String query = 'dog'}) async {
  try {
    final uri = Uri.parse('$_baseUrl?name=$query');

    final response = await http.get(
      uri,
      headers: {'X-Api-Key': _apiKey},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is List) {
        return data.map((e) => AnimalAPI.fromJson(e)).toList();
      } else {
        print('⚠️ Estrutura inesperada: $data');
        return [];
      }
    } else {
      print('❌ Erro na API Ninjas: ${response.statusCode}');
      print('Corpo: ${response.body}');
      return [];
    }
  } catch (e) {
    print('⚠️ Erro ao conectar à API Ninjas: $e');
    return [];
  }
}

/// Retorna apenas os nomes dos animais (para autocomplete no formulário)
Future<List<String>> fetchAnimalNames(String query) async {
  if (query.isEmpty) return [];
  try {
    final uri = Uri.parse('$_baseUrl?name=$query');
    final response = await http.get(uri, headers: {'X-Api-Key': _apiKey});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is List) {
        return data
            .map((e) => e['name']?.toString() ?? '')
            .where((n) => n.isNotEmpty)
            .toSet()
            .toList();
      }
    } else {
      print('❌ Erro ao buscar nomes: ${response.statusCode}');
    }
  } catch (e) {
    print('⚠️ Falha ao buscar nomes: $e');
  }
  return [];
}
