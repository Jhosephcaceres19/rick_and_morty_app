import '../entities/character.dart';
import '../repositories/character_repository.dart';

class GetCharacter {
  final CharacterRepository repository;

  GetCharacter(this.repository);

  Future<List<Character>> call() {
    return repository.getCharacter();
  }
}
