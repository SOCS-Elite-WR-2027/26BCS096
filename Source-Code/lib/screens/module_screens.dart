import 'package:flutter/material.dart';

import '../models/app_module.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';

/// Projects workspace route (`/projects`).
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ModulePlaceholderScreen(
      module: AppModule.projects,
      sectionHeading: 'Survey Projects',
      emptyTitle: 'No survey projects yet',
      emptyDescription:
          'Active and archived land-survey jobs will appear here once created.',
      highlights: <String>['Active Jobs', 'Site Details', 'Client Notes'],
    );
  }
}

/// GPS Points workspace route (`/gps-points`).
class GpsPointsScreen extends StatelessWidget {
  const GpsPointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ModulePlaceholderScreen(
      module: AppModule.gpsPoints,
      sectionHeading: 'Control Points & Coordinates',
      emptyTitle: 'No GPS points recorded yet',
      emptyDescription:
          'Captured latitude, longitude, elevation, and accuracy readings will be listed here.',
      highlights: <String>['Latitude / Longitude', 'Elevation', 'Accuracy'],
    );
  }
}

/// Map workspace route (`/map`).
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ModulePlaceholderScreen(
      module: AppModule.map,
      sectionHeading: 'Parcel & Traverse Map',
      emptyTitle: 'Map canvas ready',
      emptyDescription:
          'Recorded GPS markers, parcel boundaries, and traverse overlays will render here.',
      highlights: <String>['Parcels', 'Benchmarks', 'Traverse Lines'],
    );
  }
}

/// Measurements workspace route (`/measurements`).
class MeasurementsScreen extends StatelessWidget {
  const MeasurementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ModulePlaceholderScreen(
      module: AppModule.measurements,
      sectionHeading: 'Distance, Bearing & Area',
      emptyTitle: 'No measurements logged yet',
      emptyDescription:
          'Field distances, bearings, and parcel area calculations will appear here.',
      highlights: <String>['Distance', 'Bearing', 'Area'],
    );
  }
}

/// Reports workspace route (`/reports`).
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ModulePlaceholderScreen(
      module: AppModule.reports,
      sectionHeading: 'Field Logs & Exports',
      emptyTitle: 'No reports generated yet',
      emptyDescription:
          'Compiled survey summaries and exportable field logs will be available here.',
      highlights: <String>['Survey Summary', 'Point Sheet', 'Export'],
    );
  }
}

class _ModulePlaceholderScreen extends StatelessWidget {
  const _ModulePlaceholderScreen({
    required this.module,
    required this.sectionHeading,
    required this.emptyTitle,
    required this.emptyDescription,
    required this.highlights,
  });

  final AppModule module;
  final String sectionHeading;
  final String emptyTitle;
  final String emptyDescription;
  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return AppShell(
      activeModule: module,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Text(
            sectionHeading,
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            module.subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    module.activeIcon,
                    color: AppTheme.primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  emptyTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  emptyDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: highlights
                      .map(
                        (String item) => Chip(
                          label: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          backgroundColor: AppTheme.surfaceBackground,
                          side: const BorderSide(color: AppTheme.borderColor),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
