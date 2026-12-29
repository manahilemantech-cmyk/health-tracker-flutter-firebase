
import 'package:flutter_test/flutter_test.dart';
import 'package:health_tracker/main.dart';

void main() {
  testWidgets('Health Tracker app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const HealthTrackerApp());

    expect(find.byType(HealthTrackerApp), findsOneWidget);
  });
}
