import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class OopAggregationScreen extends StatelessWidget {
  const OopAggregationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Aggregation: objects can live independently.
class Actor {
  final String name;
  Actor(this.name);
}

class Cast {
  final List<Actor> members;
  Cast(this.members);
}
''',
      ProgrammingLanguage.swift: '''// Aggregation: objects can live independently.
struct Actor {
  let name: String
}

struct Cast {
  let members: [Actor]
}
''',
      ProgrammingLanguage.kotlin: '''// Aggregation: objects can live independently.
data class Actor(val name: String)

data class Cast(val members: List<Actor>)
''',
    };

    final cast = Cast([
      Actor('Ava Moreno'),
      Actor('Noah Lee'),
      Actor('Zoe Kim'),
    ]);

    return ConceptScaffold(
      title: 'Aggregation',
      description:
          'Aggregation models a “has-a” relationship without ownership. Cast members can exist without the Cast object.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text('Cast members: ${cast.members.map((m) => m.name).join(', ')}'),
        ),
      ],
    );
  }
}

class Actor {
  final String name;
  Actor(this.name);
}

class Cast {
  final List<Actor> members;
  Cast(this.members);
}
