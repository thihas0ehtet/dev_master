import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/concept_item.dart';
import '../services/concept_catalog.dart';
import '../widgets/section_card.dart';

class ConceptScaffold extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> sections;

  const ConceptScaffold({
    super.key,
    required this.title,
    required this.description,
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
          onPressed: () => context.go('/'),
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
            SectionCard(
              title: 'Concept',
              child: Text(description),
            ),
            const SizedBox(height: 8),
            if (meta != null) ...[
              SectionCard(
                title: 'Usage',
                child: Text(meta.usage),
              ),
              const SizedBox(height: 8),
              SectionCard(
                title: 'Pros',
                child: Text(meta.pros),
              ),
              const SizedBox(height: 8),
              SectionCard(
                title: 'Cons',
                child: Text(meta.cons),
              ),
              const SizedBox(height: 8),
            ],
          ];

          final sectionCards = <Widget>[
            ...sections,
            const SizedBox(height: 8),
          ];

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
                16 + sidePadding, 16, 16 + sidePadding, 16),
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
