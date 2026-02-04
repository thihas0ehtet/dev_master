import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class OopGenericsScreen extends StatelessWidget {
  const OopGenericsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final movieRepo = Repository<String>()..add('SOLID Ground')..add('Patterns of Tomorrow');

    return ConceptScaffold(
      title: 'Generic Types',
      sections: [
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
