import 'package:flutter/material.dart';

import '../models/app_module.dart';
import '../theme/app_tokens.dart';
import '../widgets/app_shell.dart';
import '../widgets/design_system.dart';

/// Main overview dashboard opened from "Get Started" or the Dashboard route.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return AppShell(
      activeModule: AppModule.dashboard,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth;
          final EdgeInsets padding = AppBreakpoints.pagePadding(width);
          final int columns = AppBreakpoints.metricColumns(width);
          final double contentWidth = width - padding.horizontal;
          const double spacing = AppSpacing.md;
          final double tileWidth =
              (contentWidth - spacing * (columns - 1)) / columns;

          return ListView(
            padding: padding,
            children: <Widget>[
              Text(
                'Field Overview',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: <Widget>[
                  SizedBox(
                    width: tileWidth,
                    child: const _MetricTile(
                      label: 'Projects',
                      value: '0',
                      icon: Icons.folder_outlined,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: const _MetricTile(
                      label: 'GPS Points',
                      value: '0',
                      icon: Icons.pin_drop_outlined,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: const _MetricTile(
                      label: 'Measurements',
                      value: '0',
                      icon: Icons.straighten_outlined,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: const _MetricTile(
                      label: 'Reports',
                      value: '0',
                      icon: Icons.summarize_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'Module Status',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SurveyDataTable(
                columns: const <String>['Module', 'Route', 'Records', 'Status'],
                rows: AppModule.mainModules
                    .where((AppModule m) => m.id != AppModule.dashboard.id)
                    .map(
                      (AppModule m) => <String>[
                        m.title,
                        m.route,
                        '0',
                        'Ready',
                      ],
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'Quick Access',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ...AppModule.mainModules
                  .where((AppModule m) => m.id != AppModule.dashboard.id)
                  .map(
                    (AppModule module) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: SurveyCard(
                        key: Key('quick-${module.id}'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                        onTap: () => Navigator.of(context)
                            .pushReplacementNamed(module.route),
                        child: Row(
                          children: <Widget>[
                            Icon(module.icon, color: AppColors.primary),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    module.title,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  Text(
                                    module.subtitle,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: AppColors.textSecondary,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SurveyCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: AppSpacing.md),
          Text(
            value,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
