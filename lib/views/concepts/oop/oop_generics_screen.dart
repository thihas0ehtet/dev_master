import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class OopGenericsScreen extends StatelessWidget {
  const OopGenericsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Generics: reuse logic for any type.
class Repository<T> {
  final List<T> _items = [];

  void add(T item) => _items.add(item);
  List<T> all() => List.unmodifiable(_items);
}
''',
      ProgrammingLanguage.swift: '''// Generics: reuse logic for any type.
final class Repository<T> {
  private var items: [T] = []

  func add(_ item: T) { items.append(item) }
  func all() -> [T] { items }
}
''',
      ProgrammingLanguage.kotlin: '''// Generics: reuse logic for any type.
class Repository<T> {
  private val items = mutableListOf<T>()

  fun add(item: T) = items.add(item)
  fun all(): List<T> = items.toList()
}
''',
    };

    final movieRepo = Repository<String>()..add('SOLID Ground')..add('Patterns of Tomorrow');

    return ConceptScaffold(
      title: 'Generic Types',
      description:
          'Generics allow you to write reusable, type-safe classes. A Repository can store any type of movie data without duplication.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text('Movie titles in repo: ${movieRepo.all().join(', ')}'),
        ),
      ],
    );
  }
}

class Repository<T> {
  final List<T> _items = [];

  void add(T item) => _items.add(item);
  List<T> all() => List.unmodifiable(_items);
}
