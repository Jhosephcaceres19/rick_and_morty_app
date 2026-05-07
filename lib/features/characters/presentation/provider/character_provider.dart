import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/service/character_service.dart';
import '../../data/repositories/character_respository_impl.dart';
import '../../domain/entities/character.dart';
import '../../domain/useCases/get_character.dart';

final characterProvider = FutureProvider<List<Character>>((ref) async {
  final api = CharacterApi();

  final repository = CharacterRespositoryImpl(api);

  final useCase = GetCharacter(repository);

  return useCase();
});
