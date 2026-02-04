import 'package:flutter/material.dart';
import '../../../services/rating_calculator.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class TestingUnitScreen extends StatelessWidget {
  const TestingUnitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Unit test for pure business logic.
void main() {
  test('average rating', () {
    final calc = RatingCalculator();
    expect(calc.average([4.0, 5.0, 3.0]), 4.0);
  });
}

class RatingCalculator {
  double average(List<double> values) =>
      values.reduce((a, b) => a + b) / values.length;
}
''',
      ProgrammingLanguage.swift: '''// Unit test for pure business logic.
import XCTest

final class RatingCalculatorTests: XCTestCase {
  func testAverageRating() {
    let calc = RatingCalculator()
    XCTAssertEqual(calc.average([4.0, 5.0, 3.0]), 4.0)
  }
}

struct RatingCalculator {
  func average(_ values: [Double]) -> Double {
    values.reduce(0, +) / Double(values.count)
  }
}
''',
      ProgrammingLanguage.kotlin: '''// Unit test for pure business logic.
import org.junit.Test
import org.junit.Assert.assertEquals

class RatingCalculatorTest {
  @Test
  fun averageRating() {
    val calc = RatingCalculator()
    assertEquals(4.0, calc.average(listOf(4.0, 5.0, 3.0)), 0.0)
  }
}

class RatingCalculator {
  fun average(values: List<Double>) =
    values.sum() / values.size
}
''',
    };

    final average = RatingCalculator().average([4.0, 5.0, 3.0]);

    return ConceptScaffold(
      title: 'Unit Test',
      description:
          'Unit tests validate small pieces of logic in isolation. Here, we test an average rating calculator.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text('Average rating: ${average.toStringAsFixed(1)}'),
        ),
      ],
    );
  }
}
