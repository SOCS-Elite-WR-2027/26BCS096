import 'package:flutter/material.dart';

/// Single source of truth for SurveyorSight navigation labels, icons, and routes.
class AppModule {
  const AppModule({
    required this.id,
    required this.title,
    required this.route,
    required this.subtitle,
    required this.icon,
    required this.activeIcon,
  });

  final String id;
  final String title;
  final String route;
  final String subtitle;
  final IconData icon;
  final IconData activeIcon;

  static const AppModule dashboard = AppModule(
    id: 'dashboard',
    title: 'Dashboard',
    route: '/dashboard',
    subtitle: 'Overview of active surveys and site status',
    icon: Icons.dashboard_outlined,
    activeIcon: Icons.dashboard,
  );

  static const AppModule projects = AppModule(
    id: 'projects',
    title: 'Projects',
    route: '/projects',
    subtitle: 'Organize parcel jobs and field assignments',
    icon: Icons.folder_outlined,
    activeIcon: Icons.folder,
  );

  static const AppModule gpsPoints = AppModule(
    id: 'gps-points',
    title: 'GPS Points',
    route: '/gps-points',
    subtitle: 'Manage control points, coordinates, and elevations',
    icon: Icons.pin_drop_outlined,
    activeIcon: Icons.pin_drop,
  );

  static const AppModule map = AppModule(
    id: 'map',
    title: 'Map',
    route: '/map',
    subtitle: 'Inspect parcel boundaries and traverse lines',
    icon: Icons.map_outlined,
    activeIcon: Icons.map,
  );

  static const AppModule measurements = AppModule(
    id: 'measurements',
    title: 'Measurements',
    route: '/measurements',
    subtitle: 'Review distances, bearings, and area checks',
    icon: Icons.straighten_outlined,
    activeIcon: Icons.straighten,
  );

  static const AppModule reports = AppModule(
    id: 'reports',
    title: 'Reports',
    route: '/reports',
    subtitle: 'Prepare field logs and export summaries',
    icon: Icons.summarize_outlined,
    activeIcon: Icons.summarize,
  );

  static const List<AppModule> mainModules = <AppModule>[
    dashboard,
    projects,
    gpsPoints,
    map,
    measurements,
    reports,
  ];

  static int indexOf(AppModule module) {
    final int idx = mainModules.indexWhere((AppModule m) => m.id == module.id);
    return idx >= 0 ? idx : 0;
  }

  static AppModule fromRoute(String? routeName) {
    return mainModules.firstWhere(
      (AppModule m) => m.route == routeName,
      orElse: () => dashboard,
    );
  }
}
