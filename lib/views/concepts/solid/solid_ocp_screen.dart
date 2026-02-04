import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _ocpProvider = StateProvider<bool>((ref) => false);

class SolidOcpScreen extends ConsumerWidget {
  const SolidOcpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Open-Closed: extend behavior without modifying core logic.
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
''',
      ProgrammingLanguage.swift: '''// Open-Closed: extend behavior without modifying core logic.
protocol RecommendationStrategy {
  func pick() -> String
}

struct TrendingStrategy: RecommendationStrategy {
  func pick() -> String { "Trending: Flutter & the City" }
}

struct CriticsChoiceStrategy: RecommendationStrategy {
  func pick() -> String { "Critics Choice: Patterns of Tomorrow" }
}
''',
      ProgrammingLanguage.kotlin: '''// Open-Closed: extend behavior without modifying core logic.
interface RecommendationStrategy {
  fun pick(): String
}

class TrendingStrategy : RecommendationStrategy {
  override fun pick() = "Trending: Flutter & the City"
}

class CriticsChoiceStrategy : RecommendationStrategy {
  override fun pick() = "Critics Choice: Patterns of Tomorrow"
}
''',
    };

    final useCritics = ref.watch(_ocpProvider);
    final strategy = useCritics ? CriticsChoiceStrategy() : TrendingStrategy();

    return ConceptScaffold(
      title: 'Open-Closed',
      description:
          'Classes are open for extension but closed for modification. Swap in a new strategy without touching existing logic.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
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
