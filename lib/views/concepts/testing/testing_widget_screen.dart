import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class TestingWidgetScreen extends StatefulWidget {
  const TestingWidgetScreen({super.key});

  @override
  State<TestingWidgetScreen> createState() => _TestingWidgetScreenState();
}

class _TestingWidgetScreenState extends State<TestingWidgetScreen> {
  bool liked = false;

  @override
  Widget build(BuildContext context) {

    return ConceptScaffold(
      title: 'Widget Test',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Row(
            children: [
              IconButton(
                onPressed: () => setState(() => liked = !liked),
                icon: Icon(liked ? Icons.favorite : Icons.favorite_border,
                    color: liked ? Colors.red : null),
              ),
              Text(liked ? 'Marked as favorite' : 'Tap to favorite'),
            ],
          ),
        ),
      ],
    );
  }
}
