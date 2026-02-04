import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _dipProvider = StateProvider<bool>((ref) => false);

class SolidDipScreen extends ConsumerWidget {
  const SolidDipScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Dependency Inversion: depend on abstractions.
abstract class MovieSource {
  String fetch();
}

class RemoteMovieSource implements MovieSource {
  @override
  String fetch() => 'Remote: Patterns of Tomorrow';
}

class LocalMovieSource implements MovieSource {
  @override
  String fetch() => 'Local cache: Flutter & the City';
}
''',
      ProgrammingLanguage.swift: '''// Dependency Inversion: depend on abstractions.
protocol MovieSource {
  func fetch() -> String
}

struct RemoteMovieSource: MovieSource {
  func fetch() -> String { "Remote: Patterns of Tomorrow" }
}

struct LocalMovieSource: MovieSource {
  func fetch() -> String { "Local cache: Flutter & the City" }
}
''',
      ProgrammingLanguage.kotlin: '''// Dependency Inversion: depend on abstractions.
interface MovieSource {
  fun fetch(): String
}

class RemoteMovieSource : MovieSource {
  override fun fetch() = "Remote: Patterns of Tomorrow"
}

class LocalMovieSource : MovieSource {
  override fun fetch() = "Local cache: Flutter & the City"
}
''',
    };

    final offline = ref.watch(_dipProvider);
    final source = offline ? LocalMovieSource() : RemoteMovieSource();

    return ConceptScaffold(
      title: 'Dependency Inversion',
      description:
          'High-level modules shouldn’t depend on low-level details. Both sources satisfy the same MovieSource abstraction.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(source.fetch()),
              const SizedBox(height: 12),
              SwitchListTile(
                value: offline,
                onChanged: (value) => ref.read(_dipProvider.notifier).state = value,
                title: const Text('Use offline source'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MovieSource {
  String fetch();
}

class RemoteMovieSource implements MovieSource {
  @override
  String fetch() => 'Remote: Patterns of Tomorrow';
}

class LocalMovieSource implements MovieSource {
  @override
  String fetch() => 'Local cache: Flutter & the City';
}
