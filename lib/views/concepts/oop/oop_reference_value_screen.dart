import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _valueCounterProvider = StateProvider<int>((ref) => 1);
final _refTitleProvider = StateProvider<String>((ref) => 'SOLID Ground');
final _valueTitleProvider = StateProvider<String>((ref) => 'SOLID Ground');
final _lastCopyProvider = StateProvider<String?>((ref) => null);

class OopReferenceValueScreen extends ConsumerWidget {
  const OopReferenceValueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final count = ref.watch(_valueCounterProvider);
    final refTitle = ref.watch(_refTitleProvider);
    final valueTitle = ref.watch(_valueTitleProvider);
    final lastCopy = ref.watch(_lastCopyProvider);

    return ConceptScaffold(
      title: 'Reference vs Value',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reference before: $refTitle'),
              const SizedBox(height: 6),
              Text('Value before: $valueTitle'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ref.read(_refTitleProvider.notifier).state =
                          'Updated Movie $count';
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Reference updated in place.')),
                      );
                    },
                    child: const Text('Mutate Reference'),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      ref.read(_lastCopyProvider.notifier).state =
                          'Copy Movie $count';
                      ref.read(_valueCounterProvider.notifier).state = count + 1;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Value copy created.')),
                      );
                    },
                    child: const Text('Copy Value'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text('Reference after: $refTitle'),
              Text('Value after (original unchanged): $valueTitle'),
              if (lastCopy != null) Text('Latest copy: $lastCopy'),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieRef {
  String title;
  MovieRef(this.title);
}

class MovieValue {
  final String title;
  MovieValue(this.title);

  MovieValue copyWith({String? title}) => MovieValue(title ?? this.title);
}
