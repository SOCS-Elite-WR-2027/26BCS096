import 'package:flutter/material.dart';

import '../models/app_module.dart';
import '../theme/app_tokens.dart';
import 'design_system.dart';

/// Shared responsive navigation shell used across all six SurveyorSight modules.
///
/// - Mobile (`< 720px`): [Drawer] + compact horizontal [ChoiceChip] switcher.
/// - Tablet (`720–1023px`): compact [NavigationRail].
/// - Desktop (`>= 1024px`): extended [NavigationRail] with full labels.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.activeModule,
    required this.body,
    this.actions,
  });

  final AppModule activeModule;
  final Widget body;
  final List<Widget>? actions;

  void _navigateTo(BuildContext context, AppModule target) {
    if (target.id == activeModule.id) {
      return;
    }
    Navigator.of(context).pushReplacementNamed(target.route);
  }

  void _goHome(BuildContext context) {
    Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final bool useRail = width >= AppBreakpoints.navRailMin;
        final bool isDesktop = AppBreakpoints.isDesktop(width);

        return Scaffold(
          appBar: AppBar(
            title: Text(activeModule.title),
            actions: <Widget>[
              if (actions != null) ...actions!,
              IconButton(
                key: const Key('nav-home'),
                tooltip: 'Home',
                icon: const Icon(Icons.home_outlined),
                onPressed: () => _goHome(context),
              ),
            ],
          ),
          drawer: useRail
              ? null
              : _AppDrawer(
                  activeModule: activeModule,
                  onSelectModule: (AppModule module) {
                    Navigator.of(context).pop();
                    _navigateTo(context, module);
                  },
                  onGoHome: () {
                    Navigator.of(context).pop();
                    _goHome(context);
                  },
                ),
          body: useRail
              ? Row(
                  children: <Widget>[
                    _SideNavRail(
                      activeModule: activeModule,
                      isExtended: isDesktop,
                      onSelectModule: (AppModule module) =>
                          _navigateTo(context, module),
                      onGoHome: () => _goHome(context),
                    ),
                    const VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: AppColors.border,
                    ),
                    Expanded(
                      child: SafeArea(
                        child: ResponsiveContentContainer(child: body),
                      ),
                    ),
                  ],
                )
              : Column(
                  children: <Widget>[
                    _CompactModuleStrip(
                      activeModule: activeModule,
                      onSelectModule: (AppModule module) =>
                          _navigateTo(context, module),
                    ),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.border,
                    ),
                    Expanded(
                      child: SafeArea(
                        top: false,
                        child: ResponsiveContentContainer(child: body),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _SideNavRail extends StatelessWidget {
  const _SideNavRail({
    required this.activeModule,
    required this.isExtended,
    required this.onSelectModule,
    required this.onGoHome,
  });

  final AppModule activeModule;
  final bool isExtended;
  final ValueChanged<AppModule> onSelectModule;
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      key: const Key('app-nav-rail'),
      extended: isExtended,
      backgroundColor: AppColors.surface,
      selectedIndex: AppModule.indexOf(activeModule),
      labelType: isExtended
          ? NavigationRailLabelType.none
          : NavigationRailLabelType.all,
      indicatorColor: AppColors.secondarySoft,
      selectedIconTheme: const IconThemeData(color: AppColors.secondary),
      selectedLabelTextStyle: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.w700,
        fontSize: 13,
      ),
      unselectedIconTheme: const IconThemeData(color: AppColors.textSecondary),
      unselectedLabelTextStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
        fontSize: 13,
      ),
      onDestinationSelected: (int index) =>
          onSelectModule(AppModule.mainModules[index]),
      leading: Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: isExtended ? AppSpacing.md : 0,
        ),
        child: isExtended
            ? const Row(
                children: <Widget>[
                  Icon(
                    Icons.terrain_outlined,
                    color: AppColors.primary,
                    size: 26,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    'SurveyorSight',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              )
            : const Icon(
                Icons.terrain_outlined,
                color: AppColors.primary,
                size: 28,
              ),
      ),
      trailing: Expanded(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: IconButton(
              tooltip: 'Back to Home',
              icon: const Icon(Icons.home_outlined, color: AppColors.primary),
              onPressed: onGoHome,
            ),
          ),
        ),
      ),
      destinations: AppModule.mainModules
          .map(
            (AppModule module) => NavigationRailDestination(
              icon: Icon(module.icon),
              selectedIcon: Icon(module.activeIcon),
              label: Text(module.title),
            ),
          )
          .toList(),
    );
  }
}

class _CompactModuleStrip extends StatelessWidget {
  const _CompactModuleStrip({
    required this.activeModule,
    required this.onSelectModule,
  });

  final AppModule activeModule;
  final ValueChanged<AppModule> onSelectModule;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('app-compact-nav'),
      color: AppColors.surface,
      height: 54,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        itemCount: AppModule.mainModules.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (BuildContext context, int index) {
          final AppModule module = AppModule.mainModules[index];
          final bool isActive = module.id == activeModule.id;

          return ChoiceChip(
            key: Key('chip-${module.id}'),
            label: Text(module.title),
            avatar: Icon(
              isActive ? module.activeIcon : module.icon,
              size: 16,
              color: isActive ? Colors.white : AppColors.primary,
            ),
            selected: isActive,
            showCheckmark: false,
            selectedColor: AppColors.primary,
            backgroundColor: AppColors.background,
            side: BorderSide(
              color: isActive ? AppColors.primary : AppColors.border,
            ),
            labelStyle: TextStyle(
              color: isActive ? Colors.white : AppColors.textPrimary,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13,
            ),
            onSelected: (_) => onSelectModule(module),
          );
        },
      ),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  const _AppDrawer({
    required this.activeModule,
    required this.onSelectModule,
    required this.onGoHome,
  });

  final AppModule activeModule;
  final ValueChanged<AppModule> onSelectModule;
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      key: const Key('app-nav-drawer'),
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              color: AppColors.primary,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(Icons.terrain_outlined, color: Colors.white, size: 32),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    'SurveyorSight',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Field Surveying Workspace',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                children: <Widget>[
                  ...AppModule.mainModules.map((AppModule module) {
                    final bool isActive = module.id == activeModule.id;

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 2,
                      ),
                      child: ListTile(
                        key: Key('drawer-${module.id}'),
                        selected: isActive,
                        selectedTileColor: AppColors.secondarySoft,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadii.button,
                        ),
                        leading: Icon(
                          isActive ? module.activeIcon : module.icon,
                          color: isActive
                              ? AppColors.secondary
                              : AppColors.primary,
                        ),
                        title: Text(
                          module.title,
                          style: TextStyle(
                            color: isActive
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontWeight:
                                isActive ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                        trailing: isActive
                            ? const Icon(
                                Icons.check_circle,
                                color: AppColors.secondary,
                                size: 18,
                              )
                            : null,
                        onTap: () => onSelectModule(module),
                      ),
                    );
                  }),
                  const Divider(height: AppSpacing.xl),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                    child: ListTile(
                      key: const Key('drawer-home'),
                      leading: const Icon(
                        Icons.home_outlined,
                        color: AppColors.textSecondary,
                      ),
                      title: const Text(
                        'Home',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: onGoHome,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
