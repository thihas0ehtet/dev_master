import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class OopPolymorphismScreen extends StatelessWidget {
  const OopPolymorphismScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final actions = <MovieAction>[PlayAction(), ShareAction()];

    return ConceptScaffold(
      title: 'Polymorphism',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final action in actions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(action.run('SOLID Ground')),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MovieAction {
  String run(String title);
}

class PlayAction implements MovieAction {
  @override
  String run(String title) => 'Playing "$title"';
}

class ShareAction implements MovieAction {
  @override
  String run(String title) => 'Sharing "$title" with friends';
}
