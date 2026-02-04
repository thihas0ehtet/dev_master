import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _tddProvider = StateProvider<int>((ref) => 0);

class TestingTddScreen extends ConsumerWidget {
  const TestingTddScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final points = ref.watch(_tddProvider);

    return ConceptScaffold(
      title: 'TDD Demo',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Points: $points'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  ref.read(_tddProvider.notifier).state += 1;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Point added.')),
                  );
                },
                child: const Text('Add point'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
