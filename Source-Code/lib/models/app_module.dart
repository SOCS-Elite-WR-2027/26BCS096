import 'package:flutter/material.dart';

/// Descriptor for a primary SurveyorSight workspace module.
class AppModule {
  const AppModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;

  static const AppModule dashboard = AppModule(
    id: 'dashboard',
    title: 'Dashboard',
    subtitle: 'Overview of active surveys and site status',
    icon: Icons.dashboard_outlined,
  );

  static const AppModule surveys = AppModule(
    id: 'surveys',
    title: 'Field Surveys',
    subtitle: 'Manage parcel boundaries and site jobs',
    icon: Icons.assignment_outlined,
  );

  static const AppModule benchmarks = AppModule(
    id: 'benchmarks',
    title: 'Benchmarks',
    subtitle: 'Track control points and elevations',
    icon: Icons.pin_drop_outlined,
  );

  static const AppModule maps = AppModule(
    id: 'maps',
    title: 'Maps & Plots',
    subtitle: 'Review traverse lines and plot sketches',
    icon: Icons.map_outlined,
  );

  static const AppModule reports = AppModule(
    id: 'reports',
    title: 'Reports',
    subtitle: 'Prepare field logs and export summaries',
    icon: Icons.summarize_outlined,
  );

  static const List<AppModule> mainModules = <AppModule>[
    dashboard,
    surveys,
    benchmarks,
    maps,
    reports,
  ];
}
