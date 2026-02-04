import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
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
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Widget test validates UI interactions.
void main() {
  testWidgets('favorite button toggles', (tester) async {
    await tester.pumpWidget(const FavoriteButton());
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
''',
      ProgrammingLanguage.swift: '''// UI test validates UI interactions.
import XCTest

final class FavoriteButtonTests: XCTestCase {
  func testFavoriteButtonToggles() {
    let app = XCUIApplication()
    app.launch()

    let button = app.buttons["favoriteButton"]
    XCTAssertTrue(button.exists)
    button.tap()

    XCTAssertTrue(app.images["favoriteFilled"].exists)
  }
}
''',
      ProgrammingLanguage.kotlin: '''// UI test validates UI interactions.
import androidx.test.espresso.Espresso.onView
import androidx.test.espresso.action.ViewActions.click
import androidx.test.espresso.assertion.ViewAssertions.matches
import androidx.test.espresso.matcher.ViewMatchers.isDisplayed
import androidx.test.espresso.matcher.ViewMatchers.withId
import org.junit.Test

class FavoriteButtonTest {
  @Test
  fun favoriteButtonToggles() {
    onView(withId(R.id.favoriteButton)).perform(click())
    onView(withId(R.id.favoriteFilled)).check(matches(isDisplayed()))
  }
}
''',
    };

    return ConceptScaffold(
      title: 'Widget Test',
      description:
          'Widget tests validate UI behavior. We check that tapping a button updates its icon.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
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
