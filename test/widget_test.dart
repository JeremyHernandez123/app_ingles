import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:word_formation_lab/main.dart';
import 'package:word_formation_lab/widgets/option_button.dart';

void main() {
  testWidgets('Navigates between Home, Explanation, Detail, and Questions',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WordFormationLabApp());

    // Home page is shown initially with navigation bar.
    expect(find.text('Word Formation Lab'), findsOneWidget);
    expect(find.text('Answer questions'), findsOneWidget);
    expect(find.text('Topic explanation'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    // Navigate to Explanation page.
    final topicBtn = find.text('Topic explanation');
    await tester.ensureVisible(topicBtn);
    await tester.tap(topicBtn);
    await tester.pumpAndSettle();

    expect(find.text('Word Formation Guide'), findsOneWidget);
    expect(
      find.text('Why this word and not another from its family?'),
      findsOneWidget,
    );

    // Filter by Adjectives and open the 'care' word family detail page.
    await tester.tap(find.widgetWithText(ChoiceChip, 'Adjectives'));
    await tester.pumpAndSettle();

    final careCard = find.text('CARE');
    await tester.ensureVisible(careCard);
    await tester.tap(careCard);
    await tester.pumpAndSettle();

    expect(find.text('Word family: care'), findsOneWidget);
    expect(
      find.text('Why use this word and not another from its family?'),
      findsOneWidget,
    );
    expect(find.text('careful'), findsWidgets);
    expect(find.text('carefully'), findsWidgets);

    // Return to Explanation page, then switch to Questions page.
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Questions'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 12'), findsOneWidget);

    // Answer the first question and open the family comparison from feedback.
    final firstOption = find.byType(OptionButton).first;
    await tester.tap(firstOption);
    await tester.pumpAndSettle();

    final compareButton = find.text('Why not the other words?');
    expect(compareButton, findsOneWidget);

    await tester.ensureVisible(compareButton);
    await tester.tap(compareButton);
    await tester.pumpAndSettle();

    expect(
      find.text('Why use this word and not another from its family?'),
      findsOneWidget,
    );
  });
}
