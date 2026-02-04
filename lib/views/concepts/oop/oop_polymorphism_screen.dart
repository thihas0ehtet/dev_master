import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class OopPolymorphismScreen extends StatelessWidget {
  const OopPolymorphismScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter:
          '''// Polymorphism: different classes share the same interface.
abstract class MovieAction {
  String run(String title);
}

class PlayAction implements MovieAction {
  @override
  String run(String title) => 'Playing "\$title"';
}

class ShareAction implements MovieAction {
  @override
  String run(String title) => 'Sharing "\$title" with friends';
}
''',
      ProgrammingLanguage.swift:
          '''// Polymorphism: different classes share the same interface.
protocol MovieAction {
  func run(_ title: String) -> String
}

struct PlayAction: MovieAction {
  func run(_ title: String) -> String { "Playing "(\$title)"" }
}

struct ShareAction: MovieAction {
  func run(_ title: String) -> String { "Sharing "(\$title)" with friends" }
}
''',
      ProgrammingLanguage.kotlin:
          '''// Polymorphism: different classes share the same interface.
interface MovieAction {
  fun run(title: String): String
}

class PlayAction : MovieAction {
  override fun run(title: String) = "Playing "\$title""
}

class ShareAction : MovieAction {
  override fun run(title: String) = "Sharing "\$title" with friends"
}
''',
    };

    final actions = <MovieAction>[PlayAction(), ShareAction()];

    return ConceptScaffold(
      title: 'Polymorphism',
      description:
          'Polymorphism allows different types to be treated as the same interface. Each MovieAction responds to run() in its own way.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final action in actions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(action.run('SOLID Ground')),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MovieAction {
  String run(String title);
}

class PlayAction implements MovieAction {
  @override
  String run(String title) => 'Playing "$title"';
}

class ShareAction implements MovieAction {
  @override
  String run(String title) => 'Sharing "$title" with friends';
}
