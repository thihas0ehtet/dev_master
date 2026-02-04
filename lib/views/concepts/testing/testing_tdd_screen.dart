import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

final _tddProvider = StateProvider<int>((ref) => 0);

class TestingTddScreen extends ConsumerWidget {
  const TestingTddScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// TDD cycle: red -> green -> refactor.
void main() {
  test('adds rating points', () {
    final points = RatingPoints();
    expect(points.add(2), 2); // Red first
    expect(points.add(3), 5); // Green after implementation
  });
}

class RatingPoints {
  int _total = 0;
  int add(int value) => _total += value;
}
''',
      ProgrammingLanguage.swift: '''// TDD cycle: red -> green -> refactor.
import XCTest

final class RatingPointsTests: XCTestCase {
  func testAddsRatingPoints() {
    let points = RatingPoints()
    XCTAssertEqual(points.add(2), 2) // Red first
    XCTAssertEqual(points.add(3), 5) // Green after implementation
  }
}

final class RatingPoints {
  private var total = 0
  func add(_ value: Int) -> Int {
    total += value
    return total
  }
}
''',
      ProgrammingLanguage.kotlin: '''// TDD cycle: red -> green -> refactor.
import org.junit.Test
import org.junit.Assert.assertEquals

class RatingPointsTest {
  @Test
  fun addsRatingPoints() {
    val points = RatingPoints()
    assertEquals(2, points.add(2)) // Red first
    assertEquals(5, points.add(3)) // Green after implementation
  }
}

class RatingPoints {
  private var total = 0
  fun add(value: Int): Int {
    total += value
    return total
  }
}
''',
    };

    final points = ref.watch(_tddProvider);

    return ConceptScaffold(
      title: 'TDD Demo',
      description:
          'Test-driven development uses a short feedback loop: write a failing test, implement, then refactor. This demo tracks rating points.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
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
