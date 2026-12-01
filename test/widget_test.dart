// Tests that run without a Firebase project, so they work in CI and on a
// fresh clone. Screens that talk to Firebase are not covered here.

import 'package:auberge/data/models/rating.dart';
import 'package:auberge/resources/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Rating', () {
    test('toMap keeps every field under the key Firestore expects', () {
      final rating = Rating(userId: 'user-42', rating: 4.5, timestamp: '2024-02-20');

      expect(rating.toMap(), {
        'userId': 'user-42',
        'rating': 4.5,
        'timestamp': '2024-02-20',
      });
    });
  });

  group('CustomButton', () {
    Widget host(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));

    testWidgets('shows its label and calls onTap when tapped', (tester) async {
      var tapCount = 0;
      await tester.pumpWidget(host(CustomButton(msg: 'Submit', onTap: () => tapCount++)));

      expect(find.text('Submit'), findsOneWidget);
      await tester.tap(find.byType(CustomButton));
      expect(tapCount, 1);
    });

    testWidgets('shows a spinner instead of the label while loading', (tester) async {
      await tester.pumpWidget(host(CustomButton(msg: 'Submit', onTap: () {}, loading: true)));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Submit'), findsNothing);
    });
  });
}
