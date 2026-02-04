import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _ocpProvider = StateProvider<bool>((ref) => false);

class SolidOcpScreen extends ConsumerWidget {
  const SolidOcpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final useCritics = ref.watch(_ocpProvider);
    final strategy = useCritics ? CriticsChoiceStrategy() : TrendingStrategy();

    return ConceptScaffold(
      title: 'Open-Closed',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strategy.pick()),
              const SizedBox(height: 12),
              SwitchListTile(
                value: useCritics,
                onChanged: (value) => ref.read(_ocpProvider.notifier).state = value,
                title: const Text('Use critics choice strategy'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class RecommendationStrategy {
  String pick();
}

class TrendingStrategy implements RecommendationStrategy {
  @override
  String pick() => 'Trending: Flutter & the City';
}

class CriticsChoiceStrategy implements RecommendationStrategy {
  @override
  String pick() => 'Critics Choice: Patterns of Tomorrow';
}
