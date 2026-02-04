import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _valueCounterProvider = StateProvider<int>((ref) => 1);
final _refTitleProvider = StateProvider<String>((ref) => 'SOLID Ground');
final _valueTitleProvider = StateProvider<String>((ref) => 'SOLID Ground');
final _lastCopyProvider = StateProvider<String?>((ref) => null);

class OopReferenceValueScreen extends ConsumerWidget {
  const OopReferenceValueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Reference vs Value: objects vs immutable data.
class MovieRef {
  String title;
  MovieRef(this.title);
}

class MovieValue {
  final String title;
  MovieValue(this.title);

  MovieValue copyWith({String? title}) => MovieValue(title ?? this.title);
}
''',
      ProgrammingLanguage.swift: '''// Reference vs Value: objects vs immutable data.
final class MovieRef {
  var title: String
  init(_ title: String) { self.title = title }
}

struct MovieValue {
  let title: String

  func copyWith(title: String? = nil) -> MovieValue {
    MovieValue(title: title ?? self.title)
  }
}
''',
      ProgrammingLanguage.kotlin: '''// Reference vs Value: objects vs immutable data.
class MovieRef(var title: String)

data class MovieValue(val title: String) {
  fun copyWith(title: String = this.title) = MovieValue(title)
}
''',
    };

    final count = ref.watch(_valueCounterProvider);
    final refTitle = ref.watch(_refTitleProvider);
    final valueTitle = ref.watch(_valueTitleProvider);
    final lastCopy = ref.watch(_lastCopyProvider);

    return ConceptScaffold(
      title: 'Reference vs Value',
      description:
          'Reference types share the same instance, while value types create new copies. Dart classes behave like references, but immutability gives value-like behavior.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reference before: $refTitle'),
              const SizedBox(height: 6),
              Text('Value before: $valueTitle'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ref.read(_refTitleProvider.notifier).state =
                          'Updated Movie $count';
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Reference updated in place.')),
                      );
                    },
                    child: const Text('Mutate Reference'),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      ref.read(_lastCopyProvider.notifier).state =
                          'Copy Movie $count';
                      ref.read(_valueCounterProvider.notifier).state = count + 1;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Value copy created.')),
                      );
                    },
                    child: const Text('Copy Value'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text('Reference after: $refTitle'),
              Text('Value after (original unchanged): $valueTitle'),
              if (lastCopy != null) Text('Latest copy: $lastCopy'),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieRef {
  String title;
  MovieRef(this.title);
}

class MovieValue {
  final String title;
  MovieValue(this.title);

  MovieValue copyWith({String? title}) => MovieValue(title ?? this.title);
}
