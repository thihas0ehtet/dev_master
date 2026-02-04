import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class PatternProxyScreen extends StatefulWidget {
  const PatternProxyScreen({super.key});

  @override
  State<PatternProxyScreen> createState() => _PatternProxyScreenState();
}

class _PatternProxyScreenState extends State<PatternProxyScreen> {
  final proxy = MovieApiProxy();
  String response = 'Tap to fetch movies.';

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Proxy: control access to an expensive service.
class MovieApi {
  String fetch() => 'Remote movies loaded.';
}

class MovieApiProxy {
  final MovieApi _api = MovieApi();
  int requests = 0;

  String fetch() {
    requests++;
    return _api.fetch();
  }
}
''',
      ProgrammingLanguage.swift: '''// Proxy: control access to an expensive service.
final class MovieApi {
  func fetch() -> String { "Remote movies loaded." }
}

final class MovieApiProxy {
  private let api = MovieApi()
  var requests = 0

  func fetch() -> String {
    requests += 1
    return api.fetch()
  }
}
''',
      ProgrammingLanguage.kotlin: '''// Proxy: control access to an expensive service.
class MovieApi {
  fun fetch() = "Remote movies loaded."
}

class MovieApiProxy {
  private val api = MovieApi()
  var requests = 0

  fun fetch(): String {
    requests += 1
    return api.fetch()
  }
}
''',
    };

    return ConceptScaffold(
      title: 'Proxy',
      description:
          'Proxy provides a controlled access point to a service. It can track or cache requests.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(response),
              const SizedBox(height: 8),
              Text('Requests: ${proxy.requests}'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    response = proxy.fetch();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Proxy forwarded the request.')),
                  );
                },
                child: const Text('Fetch movies'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieApi {
  String fetch() => 'Remote movies loaded.';
}

class MovieApiProxy {
  final MovieApi _api = MovieApi();
  int requests = 0;

  String fetch() {
    requests++;
    return _api.fetch();
  }
}
