import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:surveyor_sight/main.dart';
import 'package:surveyor_sight/models/app_module.dart';
import 'package:surveyor_sight/theme/app_theme.dart';
import 'package:surveyor_sight/widgets/design_system.dart';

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

  testWidgets('Desktop layout uses extended NavigationRail and module table', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const SurveyorSightApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    final NavigationRail rail =
        tester.widget<NavigationRail>(find.byKey(const Key('app-nav-rail')));
    expect(rail.extended, isTrue);
    expect(rail.selectedIndex, 0);
    expect(find.text('Field Overview'), findsOneWidget);
    expect(find.text('Module Status'), findsOneWidget);
    expect(find.byType(SurveyDataTable), findsOneWidget);
  });

  testWidgets('Tablet layout uses compact non-extended NavigationRail', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const SurveyorSightApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    final NavigationRail rail =
        tester.widget<NavigationRail>(find.byKey(const Key('app-nav-rail')));
    expect(rail.extended, isFalse);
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

  testWidgets('Mobile layout renders chip strip and Drawer navigation', (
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

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('app-nav-drawer')), findsOneWidget);

    await tester.tap(find.byKey(Key('drawer-${AppModule.measurements.id}')));
    await tester.pumpAndSettle();
    expect(find.text('Distance, Bearing & Area'), findsOneWidget);

    // Verify reusable dialog opens cleanly from module details action
    await tester.tap(find.text('Module Details'));
    await tester.pumpAndSettle();
    expect(find.text('Measurements Module'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('nav-home')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to SurveyorSight'), findsOneWidget);
  });

  testWidgets('Reusable form, card, and table components render cleanly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              children: <Widget>[
                SurveyCard(
                  child: SurveyFormField(
                    label: 'Point Label',
                    hintText: 'e.g. BM-01',
                    prefixIcon: Icons.pin_drop_outlined,
                  ),
                ),
                SizedBox(height: 16),
                SurveyDataTable(
                  columns: <String>['ID', 'Elevation'],
                  rows: <List<String>>[
                    <String>['BM-01', '142.50 m'],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('Point Label'), findsOneWidget);
    expect(find.text('BM-01'), findsOneWidget);
    expect(find.text('142.50 m'), findsOneWidget);
  });
}
