import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class PatternSingletonScreen extends StatefulWidget {
  const PatternSingletonScreen({super.key});

  @override
  State<PatternSingletonScreen> createState() => _PatternSingletonScreenState();
}

class _PatternSingletonScreenState extends State<PatternSingletonScreen> {
  int taps = 0;

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Singleton: one instance for the entire app.
class MovieCache {
  MovieCache._();
  static final MovieCache _instance = MovieCache._();

  factory MovieCache() => _instance;

  int hits = 0;
}
''',
      ProgrammingLanguage.swift: '''// Singleton: one instance for the entire app.
final class MovieCache {
  static let shared = MovieCache()
  private init() {}

  var hits = 0
}
''',
      ProgrammingLanguage.kotlin: '''// Singleton: one instance for the entire app.
object MovieCache {
  var hits = 0
}
''',
    };

    final cache = MovieCache();

    return ConceptScaffold(
      title: 'Singleton',
      description:
          'Singleton ensures only one instance exists. Every MovieCache() call returns the same object.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cache hits: ${cache.hits}'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    taps++;
                    cache.hits = taps;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Singleton cache updated.')),
                  );
                },
                child: const Text('Simulate cache hit'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieCache {
  MovieCache._();
  static final MovieCache _instance = MovieCache._();

  factory MovieCache() => _instance;

  int hits = 0;
}
