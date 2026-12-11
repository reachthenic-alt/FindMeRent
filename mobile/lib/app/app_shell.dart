import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'router.dart';

class _ShellDestination {
  const _ShellDestination({
    required this.path,
    required this.label,
    required this.appBarTitle,
    required this.icon,
  });

  final String path;
  final String label;
  final String appBarTitle;
  final IconData icon;
}

const List<_ShellDestination> _destinations = [
  _ShellDestination(
    path: AppRoutes.home,
    label: 'Home',
    appBarTitle: 'FindMeRent',
    icon: Icons.home_outlined,
  ),
  _ShellDestination(
    path: AppRoutes.student,
    label: 'Student',
    appBarTitle: 'Student',
    icon: Icons.school_outlined,
  ),
  _ShellDestination(
    path: AppRoutes.landlord,
    label: 'Landlord',
    appBarTitle: 'Landlord',
    icon: Icons.apartment_outlined,
  ),
  _ShellDestination(
    path: AppRoutes.admin,
    label: 'Admin',
    appBarTitle: 'Admin',
    icon: Icons.admin_panel_settings_outlined,
  ),
];

/// Consistent application frame shared across main shell routes.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  String _resolveTitle() {
    for (final destination in _destinations) {
      if (destination.path == location) {
        return destination.appBarTitle;
      }
    }
    return 'FindMeRent';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_resolveTitle()),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: Text(
                  'Navigation',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Divider(),
              const SizedBox(height: 8),
              for (final destination in _destinations) ...[
                ListTile(
                  leading: Icon(destination.icon),
                  title: Text(destination.label),
                  selected: location == destination.path,
                  selectedTileColor: colorScheme.primaryContainer,
                  selectedColor: colorScheme.onPrimaryContainer,
                  onTap: () {
                    Navigator.of(context).pop();
                    if (location != destination.path) {
                      context.go(destination.path);
                    }
                  },
                ),
                const SizedBox(height: 4),
              ],
            ],
          ),
        ),
      ),
      body: SafeArea(child: child),
    );
  }
}
