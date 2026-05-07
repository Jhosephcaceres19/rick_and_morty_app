import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/character_provider.dart';

class CharacterPage extends ConsumerWidget {
  const CharacterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final characterAsync = ref.watch(characterProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Rick and Morty")),
      body: characterAsync.when(
        data: (characters) {
          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) {
              final c = characters[index];

              return ListTile(
                leading: Image.network(c.image),
                title: Text(c.name),
              );
            },
          );
        },

        error: (e, _) => Text("Error:$e"),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
