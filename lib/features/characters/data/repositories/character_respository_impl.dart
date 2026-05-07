import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../service/character_service.dart';

class CharacterRespositoryImpl implements CharacterRepository {
  final CharacterApi api;

  CharacterRespositoryImpl(this.api);

  @override
  Future<List<Character>> getCharacter() async {
    final models = await api.getCharacters();
    return models
        .map((e) => Character(id: e.id, name: e.name, image: e.image))
        .toList();
  }
}
