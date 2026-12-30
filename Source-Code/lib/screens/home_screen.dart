import 'package:flutter/material.dart';

import '../models/app_module.dart';
import '../theme/app_tokens.dart';
import '../widgets/design_system.dart';

/// Welcoming home page for SurveyorSight featuring branding, a concise
/// land-surveying description, the "Get Started" CTA, and module navigation.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String routeName = '/';
  static const String appTitle = 'SurveyorSight';
  static const String appDescription =
      'A focused land-surveying companion for capturing parcel boundaries, '
      'benchmark elevations, and site observations in the field.';

  void _openModule(
    BuildContext context, [
    AppModule module = AppModule.dashboard,
  ]) {
    Navigator.of(context).pushNamed(module.route);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.lg,
        title: const Row(
          children: <Widget>[
            Icon(Icons.terrain_outlined, size: 24),
            SizedBox(width: AppSpacing.sm + 2),
            Text(
              appTitle,
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md - 2,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: const Text(
                  'FIELD TOOL',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContentContainer(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final double width = constraints.maxWidth;
              final EdgeInsets padding = AppBreakpoints.pagePadding(width);
              final int columns = AppBreakpoints.moduleColumns(width);
              final double contentWidth = width - padding.horizontal;
              const double spacing = AppSpacing.md;
              final double itemWidth =
                  (contentWidth - spacing * (columns - 1)) / columns;

              return ListView(
                padding: padding,
                children: <Widget>[
                  _HeroCard(
                    title: appTitle,
                    description: appDescription,
                    onGetStarted: () => _openModule(context, AppModule.dashboard),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const _CapabilitiesStrip(),
                  const SizedBox(height: AppSpacing.xxl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        'Main Modules',
                        style: theme.textTheme.titleMedium,
                      ),
                      TextButton(
                        onPressed: () =>
                            _openModule(context, AppModule.dashboard),
                        child: const Text('Open Dashboard'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: AppModule.mainModules.map((AppModule module) {
                      return SizedBox(
                        width: itemWidth,
                        child: _ModuleNavCard(
                          module: module,
                          onTap: () => _openModule(context, module),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const SurveyCard(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.info_outline,
                          size: 20,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            'Select Get Started or any module above to enter your surveying workspace.',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.title,
    required this.description,
    required this.onGetStarted,
  });

  final String title;
  final String description;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        borderRadius: AppRadii.hero,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.primaryDark.withOpacity(0.2),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md - 2,
              vertical: AppSpacing.xs + 1,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(AppRadii.pill),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.explore_outlined, size: 14, color: Colors.white),
                SizedBox(width: AppSpacing.xs + 2),
                Text(
                  'Land Surveying Workspace',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Welcome to $title',
            style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              description,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white.withOpacity(0.92),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          ElevatedButton.icon(
            onPressed: onGetStarted,
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: const Text('Get Started'),
          ),
        ],
      ),
    );
  }
}

class _CapabilitiesStrip extends StatelessWidget {
  const _CapabilitiesStrip();

  @override
  Widget build(BuildContext context) {
    return const SurveyCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md + 2,
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: AppSpacing.lg,
        runSpacing: AppSpacing.sm,
        children: <Widget>[
          _CapabilityBadge(
            icon: Icons.my_location_outlined,
            label: 'Boundaries',
          ),
          _CapabilityBadge(
            icon: Icons.height_outlined,
            label: 'Elevations',
          ),
          _CapabilityBadge(
            icon: Icons.description_outlined,
            label: 'Field Logs',
          ),
        ],
      ),
    );
  }
}

class _CapabilityBadge extends StatelessWidget {
  const _CapabilityBadge({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 18, color: AppColors.secondary),
        const SizedBox(width: AppSpacing.xs + 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _ModuleNavCard extends StatelessWidget {
  const _ModuleNavCard({
    required this.module,
    required this.onTap,
  });

  final AppModule module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SurveyCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(AppRadii.sm + 2),
            ),
            child: Icon(
              module.icon,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            module.title,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            module.subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
