import 'package:flutter/material.dart';

import 'models/app_module.dart';
import 'screens/dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/module_screens.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SurveyorSightApp());
}

/// Root widget for the SurveyorSight Flutter application.
class SurveyorSightApp extends StatelessWidget {
  const SurveyorSightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SurveyorSight',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: HomeScreen.routeName,
      routes: <String, WidgetBuilder>{
        HomeScreen.routeName: (_) => const HomeScreen(),
        AppModule.dashboard.route: (_) => const DashboardScreen(),
        AppModule.projects.route: (_) => const ProjectsScreen(),
        AppModule.gpsPoints.route: (_) => const GpsPointsScreen(),
        AppModule.map.route: (_) => const MapScreen(),
        AppModule.measurements.route: (_) => const MeasurementsScreen(),
        AppModule.reports.route: (_) => const ReportsScreen(),
      },
      onUnknownRoute: (_) => MaterialPageRoute<void>(
        builder: (_) => const HomeScreen(),
      ),
    );
  }
}
