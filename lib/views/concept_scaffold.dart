import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/concept_item.dart';
import '../services/concept_catalog.dart';
import '../widgets/code_snippet_card.dart';
import '../widgets/section_card.dart';

class ConceptScaffold extends StatelessWidget {
  final String title;
  final List<Widget> sections;

  const ConceptScaffold({
    super.key,
    required this.title,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
    ConceptItem? meta;
    for (final item in ConceptCatalog.items) {
      if (item.title == title) {
        meta = item;
        break;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back to home',
          onPressed: () => context.pop(),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final contentWidth = width > 1100 ? 1100.0 : width;
          final sidePadding =
              width > contentWidth ? (width - contentWidth) / 2 : 0.0;
          final isWide = width >= 900;

          final metaCards = <Widget>[
            if (meta != null) ...[
              if (meta.conceptImage.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    meta.conceptImage,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 220,
                      color: Theme.of(context)
                          .colorScheme
                          .surface
                          .withOpacity(0.6),
                      alignment: Alignment.center,
                      child: const Text('Image failed to load'),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              SectionCard(
                title: 'Concept',
                child: Text(meta.description),
              ),
              const SizedBox(height: 8),
            ],
            if (meta != null) ...[
              SectionCard(
                title: 'Usage',
                child: Text(meta.usage),
              ),
              const SizedBox(height: 8),
              SectionCard(
                title: 'Pros & Cons',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          color: Colors.green.shade600,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(meta.pros)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.cancel_outlined,
                          color: Colors.red.shade400,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(meta.cons)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ];

          final sectionCards = <Widget>[
            if (meta != null && meta.codeSamples.isNotEmpty) ...[
              CodeSnippetCard(codeSamples: meta.codeSamples),
              const SizedBox(height: 8),
            ],
            ...sections,
            const SizedBox(height: 8),
          ];

          return SingleChildScrollView(
            padding:
                EdgeInsets.fromLTRB(16 + sidePadding, 16, 16 + sidePadding, 16),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: metaCards,
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: sectionCards,
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...metaCards,
                      ...sectionCards,
                    ],
                  ),
          );
        },
      ),
    );
  }
}
