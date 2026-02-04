import 'package:flutter/material.dart';
import '../../../services/rating_calculator.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class TestingUnitScreen extends StatelessWidget {
  const TestingUnitScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final average = RatingCalculator().average([4.0, 5.0, 3.0]);

    return ConceptScaffold(
      title: 'Unit Test',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Text('Average rating: ${average.toStringAsFixed(1)}'),
        ),
      ],
    );
  }
}
