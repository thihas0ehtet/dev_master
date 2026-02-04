import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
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

    final cache = MovieCache();

    return ConceptScaffold(
      title: 'Singleton',
      sections: [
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
