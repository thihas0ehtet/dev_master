import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _encapsulationRatingProvider = StateProvider<double>((ref) => 3.8);

class OopEncapsulationScreen extends ConsumerWidget {
  const OopEncapsulationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rating = ref.watch(_encapsulationRatingProvider);

    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Encapsulation: keep rating rules inside the class.
class RatingBox {
  double _rating = 0;

  double get rating => _rating;

  void update(double value) {
    // Clamp to valid range for movie ratings.
    _rating = value.clamp(0.0, 5.0);
  }
}
''',
      ProgrammingLanguage.swift: '''// Encapsulation: keep rating rules inside the class.
final class RatingBox {
  private var rating: Double = 0

  var value: Double { rating }

  func update(_ value: Double) {
    // Clamp to valid range for movie ratings.
    rating = min(max(value, 0.0), 5.0)
  }
}
''',
      ProgrammingLanguage.kotlin: '''// Encapsulation: keep rating rules inside the class.
class RatingBox {
  private var rating = 0.0

  val value: Double
    get() = rating

  fun update(value: Double) {
    // Clamp to valid range for movie ratings.
    rating = value.coerceIn(0.0, 5.0)
  }
}
''',
    };

    return ConceptScaffold(
      title: 'Encapsulation',
      description:
          'Encapsulation keeps internal state private and exposes a safe API. Here, a movie rating can only be updated through a controlled method that enforces valid values.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Current rating: ${rating.toStringAsFixed(1)}'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      final next = (rating + 0.6).clamp(0.0, 5.0);
                      ref.read(_encapsulationRatingProvider.notifier).state = next;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Rating updated safely.')),
                      );
                    },
                    child: const Text('Increase rating'),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      ref.read(_encapsulationRatingProvider.notifier).state = 6.2;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Invalid input clamped to 5.0.')),
                      );
                    },
                    child: const Text('Try invalid rating'),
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
