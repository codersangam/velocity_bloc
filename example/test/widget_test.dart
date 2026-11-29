// Basic smoke test for the IncrementDecrement example screen.
//
// It verifies that a `VelocityBloc<int>` updates the UI through
// `onUpdateData` when the counter buttons are tapped.

import 'package:example/screens/increment_decrement/increment_decrement_imports.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('increments and decrements the counter', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: IncrementDecrement(title: 'Increment Decrement'),
      ),
    );

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('Increment'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Decrement'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });
}
