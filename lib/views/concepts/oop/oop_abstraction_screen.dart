import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _abstractionStyleProvider = StateProvider<int>((ref) => 0);

class OopAbstractionScreen extends ConsumerWidget {
  const OopAbstractionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final selected = ref.watch(_abstractionStyleProvider);
    final renderer = selected == 0 ? TextRenderer() : PosterRenderer();

    return ConceptScaffold(
      title: 'Abstraction',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(renderer.render('The River of Ideas')),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(_abstractionStyleProvider.notifier).state = 0,
                    child: const Text('Text Renderer'),
                  ),
                  OutlinedButton(
                    onPressed: () =>
                        ref.read(_abstractionStyleProvider.notifier).state = 1,
                    child: const Text('Poster Renderer'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MovieRenderer {
  String render(String title);
}

class TextRenderer implements MovieRenderer {
  @override
  String render(String title) => '🎬 $title';
}

class PosterRenderer implements MovieRenderer {
  @override
  String render(String title) => '[$title Poster]';
}
