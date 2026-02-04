import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _dipProvider = StateProvider<bool>((ref) => false);

class SolidDipScreen extends ConsumerWidget {
  const SolidDipScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final offline = ref.watch(_dipProvider);
    final source = offline ? LocalMovieSource() : RemoteMovieSource();

    return ConceptScaffold(
      title: 'Dependency Inversion',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(source.fetch()),
              const SizedBox(height: 12),
              SwitchListTile(
                value: offline,
                onChanged: (value) => ref.read(_dipProvider.notifier).state = value,
                title: const Text('Use offline source'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

abstract class MovieSource {
  String fetch();
}

class RemoteMovieSource implements MovieSource {
  @override
  String fetch() => 'Remote: Patterns of Tomorrow';
}

class LocalMovieSource implements MovieSource {
  @override
  String fetch() => 'Local cache: Flutter & the City';
}
