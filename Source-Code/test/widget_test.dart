import 'package:flutter_test/flutter_test.dart';
import 'package:surveyor_sight/main.dart';

void main() {
  testWidgets('SurveyorSight home shell renders branding', (WidgetTester tester) async {
    await tester.pumpWidget(const SurveyorSightApp());

    expect(find.text('SurveyorSight'), findsOneWidget);
    expect(find.text('Welcome to SurveyorSight'), findsOneWidget);
  });
}
