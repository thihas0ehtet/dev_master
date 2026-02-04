import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class PatternObserverScreen extends StatefulWidget {
  const PatternObserverScreen({super.key});

  @override
  State<PatternObserverScreen> createState() => _PatternObserverScreenState();
}

class _PatternObserverScreenState extends State<PatternObserverScreen> {
  final notifier = MovieNotifier();
  String message = 'No updates yet.';

  @override
  void initState() {
    super.initState();
    notifier.addListener((value) {
      setState(() {
        message = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Observer: listeners react to changes.
class MovieNotifier {
  final List<void Function(String)> _listeners = [];

  void addListener(void Function(String) listener) => _listeners.add(listener);

  void notify(String message) {
    for (final listener in _listeners) {
      listener(message);
    }
  }
}
''',
      ProgrammingLanguage.swift: '''// Observer: listeners react to changes.
final class MovieNotifier {
  private var listeners: [(String) -> Void] = []

  func addListener(_ listener: @escaping (String) -> Void) {
    listeners.append(listener)
  }

  func notify(_ message: String) {
    listeners.forEach { \$0(message) }
  }
}
''',
      ProgrammingLanguage.kotlin: '''// Observer: listeners react to changes.
class MovieNotifier {
  private val listeners = mutableListOf<(String) -> Unit>()

  fun addListener(listener: (String) -> Unit) = listeners.add(listener)

  fun notify(message: String) {
    listeners.forEach { it(message) }
  }
}
''',
    };

    return ConceptScaffold(
      title: 'Observer',
      description:
          'Observer lets multiple listeners react to updates. Here, a notifier broadcasts changes to its subscribers.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  notifier.notify('Observer ping: new trailer available.');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Observers notified.')),
                  );
                },
                child: const Text('Notify observers'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieNotifier {
  final List<void Function(String)> _listeners = [];

  void addListener(void Function(String) listener) => _listeners.add(listener);

  void notify(String message) {
    for (final listener in _listeners) {
      listener(message);
    }
  }
}
