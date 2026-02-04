import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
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

    return ConceptScaffold(
      title: 'Proxy',
      sections: [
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
