import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class SolidSrpScreen extends StatelessWidget {
  const SolidSrpScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final formatter = MovieFormatter();
    final formatted = formatter.format('Patterns of Tomorrow', 4.8);

    return ConceptScaffold(
      title: 'Single Responsibility',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Text('Formatted movie: $formatted'),
        ),
      ],
    );
  }
}

class MovieFormatter {
  String format(String title, double rating) =>
      '$title • ${rating.toStringAsFixed(1)}';
}

class MoviePrinter {
  void printLine(String text) {}
}
