import 'package:flutter_test/flutter_test.dart';

import 'package:measurement_game/main.dart';

void main() {
  testWidgets('app loads the home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MeasurementGameApp());
    await tester.pumpAndSettle();

    expect(find.text('Measurement Adventure'), findsOneWidget);
  });
}
