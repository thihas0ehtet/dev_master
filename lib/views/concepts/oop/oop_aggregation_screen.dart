import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class OopAggregationScreen extends StatelessWidget {
  const OopAggregationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final cast = Cast([
      Actor('Ava Moreno'),
      Actor('Noah Lee'),
      Actor('Zoe Kim'),
    ]);

    return ConceptScaffold(
      title: 'Aggregation',
      sections: [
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
