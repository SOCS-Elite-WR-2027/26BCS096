import 'package:flutter/material.dart';

import '../models/app_module.dart';
import '../theme/app_theme.dart';

/// Shared responsive navigation shell used across all six SurveyorSight modules.
///
/// - Wide screens (`>= 720px`): displays a persistent [NavigationRail].
/// - Compact screens (`< 720px`): displays a [Drawer] and a compact horizontal
///   module switcher bar so every route stays reachable with clear active state.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.activeModule,
    required this.body,
    this.actions,
  });

  static const double wideBreakpoint = 720;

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
        final bool isWide = constraints.maxWidth >= wideBreakpoint;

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
          drawer: isWide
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
          body: isWide
              ? Row(
                  children: <Widget>[
                    _SideNavRail(
                      activeModule: activeModule,
                      onSelectModule: (AppModule module) =>
                          _navigateTo(context, module),
                      onGoHome: () => _goHome(context),
                    ),
                    const VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: AppTheme.borderColor,
                    ),
                    Expanded(child: SafeArea(child: body)),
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
                      color: AppTheme.borderColor,
                    ),
                    Expanded(child: SafeArea(top: false, child: body)),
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
    required this.onSelectModule,
    required this.onGoHome,
  });

  final AppModule activeModule;
  final ValueChanged<AppModule> onSelectModule;
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      key: const Key('app-nav-rail'),
      backgroundColor: Colors.white,
      selectedIndex: AppModule.indexOf(activeModule),
      labelType: NavigationRailLabelType.all,
      indicatorColor: AppTheme.secondaryColor.withOpacity(0.16),
      selectedIconTheme: const IconThemeData(color: AppTheme.secondaryColor),
      selectedLabelTextStyle: const TextStyle(
        color: AppTheme.primaryColor,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      unselectedIconTheme: const IconThemeData(color: AppTheme.textSecondary),
      unselectedLabelTextStyle: const TextStyle(
        color: AppTheme.textSecondary,
        fontWeight: FontWeight.w500,
        fontSize: 12,
      ),
      onDestinationSelected: (int index) =>
          onSelectModule(AppModule.mainModules[index]),
      leading: const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Icon(
          Icons.terrain_outlined,
          color: AppTheme.primaryColor,
          size: 28,
        ),
      ),
      trailing: Expanded(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: IconButton(
              tooltip: 'Back to Home',
              icon: const Icon(Icons.home_outlined, color: AppTheme.primaryColor),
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
      color: Colors.white,
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: AppModule.mainModules.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (BuildContext context, int index) {
          final AppModule module = AppModule.mainModules[index];
          final bool isActive = module.id == activeModule.id;

          return ChoiceChip(
            key: Key('chip-${module.id}'),
            label: Text(module.title),
            avatar: Icon(
              isActive ? module.activeIcon : module.icon,
              size: 16,
              color: isActive ? Colors.white : AppTheme.primaryColor,
            ),
            selected: isActive,
            showCheckmark: false,
            selectedColor: AppTheme.primaryColor,
            backgroundColor: AppTheme.surfaceBackground,
            side: BorderSide(
              color: isActive ? AppTheme.primaryColor : AppTheme.borderColor,
            ),
            labelStyle: TextStyle(
              color: isActive ? Colors.white : AppTheme.textPrimary,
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
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: AppTheme.primaryColor,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(Icons.terrain_outlined, color: Colors.white, size: 32),
                  SizedBox(height: 10),
                  Text(
                    'SurveyorSight',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Field Surveying Workspace',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: <Widget>[
                  ...AppModule.mainModules.map((AppModule module) {
                    final bool isActive = module.id == activeModule.id;

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      child: ListTile(
                        key: Key('drawer-${module.id}'),
                        selected: isActive,
                        selectedTileColor:
                            AppTheme.secondaryColor.withOpacity(0.12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        leading: Icon(
                          isActive ? module.activeIcon : module.icon,
                          color: isActive
                              ? AppTheme.secondaryColor
                              : AppTheme.primaryColor,
                        ),
                        title: Text(
                          module.title,
                          style: TextStyle(
                            color: isActive
                                ? AppTheme.primaryColor
                                : AppTheme.textPrimary,
                            fontWeight:
                                isActive ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                        trailing: isActive
                            ? const Icon(
                                Icons.check_circle,
                                color: AppTheme.secondaryColor,
                                size: 18,
                              )
                            : null,
                        onTap: () => onSelectModule(module),
                      ),
                    );
                  }),
                  const Divider(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ListTile(
                      key: const Key('drawer-home'),
                      leading: const Icon(
                        Icons.home_outlined,
                        color: AppTheme.textSecondary,
                      ),
                      title: const Text(
                        'Home',
                        style: TextStyle(color: AppTheme.textPrimary),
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
