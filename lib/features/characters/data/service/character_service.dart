import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';

class CharacterApi {
  Future<List<CharacterModel>> getCharacters() async {
    final response = await http.get(
      Uri.parse("https://rickandmortyapi.com/api/character"),
    );

    final data = jsonDecode(response.body);

    final List results = data['results'];

    return results.map((e) => CharacterModel.fromJson(e)).toList();
  }
}
