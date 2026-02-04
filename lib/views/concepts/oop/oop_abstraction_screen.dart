import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _abstractionStyleProvider = StateProvider<int>((ref) => 0);

class OopAbstractionScreen extends ConsumerWidget {
  const OopAbstractionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter:
          '''// Abstraction: hide rendering details behind an interface.
abstract class MovieRenderer {
  String render(String title);
}

class TextRenderer implements MovieRenderer {
  @override
  String render(String title) => '🎬 \$title';
}

class PosterRenderer implements MovieRenderer {
  @override
  String render(String title) => '[\$title Poster]';
}
''',
      ProgrammingLanguage.swift:
          '''// Abstraction: hide rendering details behind an interface.
protocol MovieRenderer {
  func render(_ title: String) -> String
}

struct TextRenderer: MovieRenderer {
  func render(_ title: String) -> String { "🎬 (\$title)" }
}

struct PosterRenderer: MovieRenderer {
  func render(_ title: String) -> String { "[(\$title) Poster]" }
}
''',
      ProgrammingLanguage.kotlin:
          '''// Abstraction: hide rendering details behind an interface.
interface MovieRenderer {
  fun render(title: String): String
}

class TextRenderer : MovieRenderer {
  override fun render(title: String) = "🎬 \$title"
}

class PosterRenderer : MovieRenderer {
  override fun render(title: String) = "[\$title Poster]"
}
''',
    };

    final selected = ref.watch(_abstractionStyleProvider);
    final renderer = selected == 0 ? TextRenderer() : PosterRenderer();

    return ConceptScaffold(
      title: 'Abstraction',
      description:
          'Abstraction focuses on what an object does, not how it does it. Switching renderers doesn’t change how the screen uses them.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(renderer.render('The River of Ideas')),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(_abstractionStyleProvider.notifier).state = 0,
                    child: const Text('Text Renderer'),
                  ),
                  OutlinedButton(
                    onPressed: () =>
                        ref.read(_abstractionStyleProvider.notifier).state = 1,
                    child: const Text('Poster Renderer'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MovieRenderer {
  String render(String title);
}

class TextRenderer implements MovieRenderer {
  @override
  String render(String title) => '🎬 $title';
}

class PosterRenderer implements MovieRenderer {
  @override
  String render(String title) => '[$title Poster]';
}
