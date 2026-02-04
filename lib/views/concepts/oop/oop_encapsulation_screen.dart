import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _encapsulationRatingProvider = StateProvider<double>((ref) => 3.8);

class OopEncapsulationScreen extends ConsumerWidget {
  const OopEncapsulationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rating = ref.watch(_encapsulationRatingProvider);

    return ConceptScaffold(
      title: 'Encapsulation',
      sections: [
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
