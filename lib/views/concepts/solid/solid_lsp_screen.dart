import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class SolidLspScreen extends StatelessWidget {
  const SolidLspScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final players = [StreamingPlayer(), OfflinePlayer()];

    return ConceptScaffold(
      title: 'Liskov Substitution',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final player in players)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(player.play()),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MoviePlayer {
  String play();
}

class StreamingPlayer implements MoviePlayer {
  @override
  String play() => 'Streaming movie now.';
}

class OfflinePlayer implements MoviePlayer {
  @override
  String play() => 'Playing downloaded movie.';
}
