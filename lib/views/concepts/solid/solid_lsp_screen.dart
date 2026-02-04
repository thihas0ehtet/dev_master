import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class SolidLspScreen extends StatelessWidget {
  const SolidLspScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Liskov Substitution: subclasses must honor base contracts.
abstract class MoviePlayer {
  String play();
}

class StreamingPlayer implements MoviePlayer {
  @override
  String play() => 'Streaming movie now.';
}

class OfflinePlayer implements MoviePlayer {
  @override
  String play() => 'Playing downloaded movie.';
}
''',
      ProgrammingLanguage.swift: '''// Liskov Substitution: subclasses must honor base contracts.
protocol MoviePlayer {
  func play() -> String
}

struct StreamingPlayer: MoviePlayer {
  func play() -> String { "Streaming movie now." }
}

struct OfflinePlayer: MoviePlayer {
  func play() -> String { "Playing downloaded movie." }
}
''',
      ProgrammingLanguage.kotlin: '''// Liskov Substitution: subclasses must honor base contracts.
interface MoviePlayer {
  fun play(): String
}

class StreamingPlayer : MoviePlayer {
  override fun play() = "Streaming movie now."
}

class OfflinePlayer : MoviePlayer {
  override fun play() = "Playing downloaded movie."
}
''',
    };

    final players = [StreamingPlayer(), OfflinePlayer()];

    return ConceptScaffold(
      title: 'Liskov Substitution',
      description:
          'Subtypes should be replaceable without breaking expectations. Both players provide a valid play() response.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final player in players)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(player.play()),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MoviePlayer {
  String play();
}

class StreamingPlayer implements MoviePlayer {
  @override
  String play() => 'Streaming movie now.';
}

class OfflinePlayer implements MoviePlayer {
  @override
  String play() => 'Playing downloaded movie.';
}
