import 'package:flutter/material.dart';

import '../models/app_module.dart';
import '../theme/app_tokens.dart';
import '../widgets/app_shell.dart';
import '../widgets/design_system.dart';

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
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final EdgeInsets padding =
              AppBreakpoints.pagePadding(constraints.maxWidth);

          return ListView(
            padding: padding,
            children: <Widget>[
              Text(sectionHeading, style: theme.textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(module.subtitle, style: theme.textTheme.bodySmall),
              const SizedBox(height: AppSpacing.lg),
              SurveyCard(
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Icon(
                        module.activeIcon,
                        color: AppColors.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(emptyTitle, style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs + 2),
                    Text(emptyDescription, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: AppSpacing.lg),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: highlights
                          .map(
                            (String item) => Chip(
                              label: Text(
                                item,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              backgroundColor: AppColors.background,
                              side: AppBorders.subtle,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    OutlinedButton.icon(
                      onPressed: () {
                        SurveyDialog.confirm(
                          context,
                          title: '${module.title} Module',
                          message:
                              'This workspace is styled and ready for field data entry in an upcoming commit.',
                          confirmLabel: 'OK',
                          cancelLabel: 'Close',
                          icon: module.activeIcon,
                        );
                      },
                      icon: const Icon(Icons.info_outline, size: 18),
                      label: const Text('Module Details'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
