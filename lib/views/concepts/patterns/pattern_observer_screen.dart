import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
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

    return ConceptScaffold(
      title: 'Observer',
      sections: [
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
