import 'package:flutter_test/flutter_test.dart';
import 'package:surveyor_sight/main.dart';

void main() {
  testWidgets('Home page renders branding, description, CTA, and modules', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurveyorSightApp());

    expect(find.text('SurveyorSight'), findsOneWidget);
    expect(find.text('Welcome to SurveyorSight'), findsOneWidget);
    expect(find.textContaining('land-surveying'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    expect(find.text('Main Modules'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Field Surveys'), findsOneWidget);
    expect(find.text('Benchmarks'), findsOneWidget);
    expect(find.text('Maps & Plots'), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
  });

  testWidgets('Tapping Get Started opens the dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurveyorSightApp());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('SurveyorSight Dashboard'), findsOneWidget);
    expect(find.text('Field Overview'), findsOneWidget);
    expect(find.text('Active Surveys'), findsOneWidget);
  });

  testWidgets('Tapping a module card opens dashboard focused on that module', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurveyorSightApp());

    await tester.ensureVisible(find.text('Benchmarks'));
    await tester.tap(find.text('Benchmarks'));
    await tester.pumpAndSettle();

    expect(find.text('SurveyorSight Dashboard'), findsOneWidget);
    expect(find.text('Benchmarks'), findsWidgets);
  });
}
