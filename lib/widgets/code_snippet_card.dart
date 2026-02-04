import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/concept_item.dart';
import '../viewmodels/settings_viewmodel.dart';
import 'section_card.dart';

class CodeSnippetCard extends ConsumerWidget {
  final List<CodeSample> codeSamples;
  final String? helper;

  const CodeSnippetCard({
    super.key,
    required this.codeSamples,
    this.helper,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final language = settings.codeLanguage;
    final selected = _pickSample(language);
    final code = selected?.code ?? codeSamples.first.code;
    final languageLabel = _labelFor(selected?.language ?? language);

    return SectionCard(
      title: 'Code ($languageLabel)',
      trailing: IconButton(
        tooltip: 'Copy code',
        icon: const Icon(Icons.copy_rounded),
        onPressed: () async {
          await Clipboard.setData(ClipboardData(text: code));
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Code copied to clipboard')),
            );
          }
        },
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (helper != null) ...[
              Text(
                helper!,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: 12),
            ],
            SelectableText(
              code,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12.5,
                color: Colors.white,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  CodeSample? _pickSample(ProgrammingLanguage language) {
    for (final sample in codeSamples) {
      if (sample.language == language) {
        return sample;
      }
    }
    return null;
  }

  String _labelFor(ProgrammingLanguage language) {
    switch (language) {
      case ProgrammingLanguage.swift:
        return 'Swift';
      case ProgrammingLanguage.kotlin:
        return 'Kotlin';
      case ProgrammingLanguage.flutter:
        return 'Flutter';
    }
  }
}
