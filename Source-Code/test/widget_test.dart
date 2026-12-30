import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:surveyor_sight/main.dart';
import 'package:surveyor_sight/models/app_module.dart';

void main() {
  testWidgets('Home page renders branding, description, CTA, and all 6 modules', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurveyorSightApp());

    expect(find.text('SurveyorSight'), findsOneWidget);
    expect(find.text('Welcome to SurveyorSight'), findsOneWidget);
    expect(find.textContaining('land-surveying'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    for (final AppModule module in AppModule.mainModules) {
      expect(find.text(module.title), findsOneWidget);
    }
  });

  testWidgets('Tapping Get Started opens Dashboard with wide NavigationRail', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const SurveyorSightApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('app-nav-rail')), findsOneWidget);
    expect(find.text('Field Overview'), findsOneWidget);

    final NavigationRail rail =
        tester.widget<NavigationRail>(find.byKey(const Key('app-nav-rail')));
    expect(rail.selectedIndex, 0);
  });

  testWidgets('Wide NavigationRail switches cleanly across all 6 modules', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final Map<String, String> expectedHeadings = <String, String>{
      AppModule.dashboard.id: 'Field Overview',
      AppModule.projects.id: 'Survey Projects',
      AppModule.gpsPoints.id: 'Control Points & Coordinates',
      AppModule.map.id: 'Parcel & Traverse Map',
      AppModule.measurements.id: 'Distance, Bearing & Area',
      AppModule.reports.id: 'Field Logs & Exports',
    };

    await tester.pumpWidget(const SurveyorSightApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    for (int i = 0; i < AppModule.mainModules.length; i++) {
      final AppModule module = AppModule.mainModules[i];
      await tester.tap(
        find.descendant(
          of: find.byKey(const Key('app-nav-rail')),
          matching: find.text(module.title),
        ),
      );
      await tester.pumpAndSettle();

      final NavigationRail rail =
          tester.widget<NavigationRail>(find.byKey(const Key('app-nav-rail')));
      expect(rail.selectedIndex, i);
      expect(find.text(expectedHeadings[module.id]!), findsOneWidget);
    }
  });

  testWidgets('Compact screen renders chip strip and Drawer navigation', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const SurveyorSightApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('app-compact-nav')), findsOneWidget);
    expect(find.byKey(const Key('app-nav-rail')), findsNothing);

    // Navigate via Drawer to Measurements
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('app-nav-drawer')), findsOneWidget);

    await tester.tap(find.byKey(Key('drawer-${AppModule.measurements.id}')));
    await tester.pumpAndSettle();
    expect(find.text('Distance, Bearing & Area'), findsOneWidget);

    // Return home via Home icon button
    await tester.tap(find.byKey(const Key('nav-home')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to SurveyorSight'), findsOneWidget);
  });
}
