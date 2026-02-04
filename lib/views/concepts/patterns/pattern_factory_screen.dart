import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _factoryProvider = StateProvider<String>((ref) => 'sci-fi');

class PatternFactoryScreen extends ConsumerWidget {
  const PatternFactoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Factory: centralize object creation.
class MovieFactory {
  MovieData create(String type) {
    switch (type) {
      case 'drama':
        return MovieData('The River of Ideas', 'Drama');
      case 'sci-fi':
      default:
        return MovieData('Patterns of Tomorrow', 'Sci-Fi');
    }
  }
}

class MovieData {
  final String title;
  final String genre;
  MovieData(this.title, this.genre);
}
''',
      ProgrammingLanguage.swift: '''// Factory: centralize object creation.
final class MovieFactory {
  func create(_ type: String) -> MovieData {
    switch type {
    case "drama":
      return MovieData(title: "The River of Ideas", genre: "Drama")
    default:
      return MovieData(title: "Patterns of Tomorrow", genre: "Sci-Fi")
    }
  }
}

struct MovieData {
  let title: String
  let genre: String
}
''',
      ProgrammingLanguage.kotlin: '''// Factory: centralize object creation.
class MovieFactory {
  fun create(type: String): MovieData =
    when (type) {
      "drama" -> MovieData("The River of Ideas", "Drama")
      else -> MovieData("Patterns of Tomorrow", "Sci-Fi")
    }
}

data class MovieData(val title: String, val genre: String)
''',
    };

    final type = ref.watch(_factoryProvider);
    final factory = MovieFactory();
    final movie = factory.create(type);

    return ConceptScaffold(
      title: 'Factory',
      description:
          'Factories encapsulate object creation. The UI just asks for a type and gets the correct movie instance.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Movie: ${movie.title} • ${movie.genre}'),
              const SizedBox(height: 12),
              DropdownButton<String>(
                value: type,
                items: const [
                  DropdownMenuItem(value: 'sci-fi', child: Text('Sci-Fi')),
                  DropdownMenuItem(value: 'drama', child: Text('Drama')),
                ],
                onChanged: (value) =>
                    ref.read(_factoryProvider.notifier).state = value ?? 'sci-fi',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieFactory {
  MovieData create(String type) {
    switch (type) {
      case 'drama':
        return MovieData('The River of Ideas', 'Drama');
      case 'sci-fi':
      default:
        return MovieData('Patterns of Tomorrow', 'Sci-Fi');
    }
  }
}

class MovieData {
  final String title;
  final String genre;
  MovieData(this.title, this.genre);
}
