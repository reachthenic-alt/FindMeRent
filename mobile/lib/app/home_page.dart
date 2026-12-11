import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'router.dart';

class _HomeRouteItem {
  const _HomeRouteItem({
    required this.title,
    required this.subtitle,
    required this.route,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String route;
  final IconData icon;
}

const List<_HomeRouteItem> _authRoutes = [
  _HomeRouteItem(
    title: 'Login',
    subtitle: 'Existing user sign in (outside shell)',
    route: AppRoutes.login,
    icon: Icons.login,
  ),
  _HomeRouteItem(
    title: 'Register',
    subtitle: 'Create a new account (outside shell)',
    route: AppRoutes.register,
    icon: Icons.person_add_outlined,
  ),
];

const List<_HomeRouteItem> _portalRoutes = [
  _HomeRouteItem(
    title: 'Student',
    subtitle: 'Browse and manage student rentals',
    route: AppRoutes.student,
    icon: Icons.school_outlined,
  ),
  _HomeRouteItem(
    title: 'Landlord',
    subtitle: 'Manage listings and enquiries',
    route: AppRoutes.landlord,
    icon: Icons.apartment_outlined,
  ),
  _HomeRouteItem(
    title: 'Admin',
    subtitle: 'Platform administration',
    route: AppRoutes.admin,
    icon: Icons.admin_panel_settings_outlined,
  ),
];

/// Development navigation landing page at '/'.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Student Rental Marketplace',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Development navigation for foundation routes.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        _RouteSection(
          heading: 'Authentication',
          items: _authRoutes,
        ),
        const SizedBox(height: 20),
        _RouteSection(
          heading: 'Application Portals',
          items: _portalRoutes,
        ),
      ],
    );
  }
}

class _RouteSection extends StatelessWidget {
  const _RouteSection({
    required this.heading,
    required this.items,
  });

  final String heading;
  final List<_HomeRouteItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: theme.textTheme.titleSmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        for (final item in items) ...[
          Card(
            child: ListTile(
              leading: Icon(item.icon, color: colorScheme.primary),
              title: Text(item.title),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go(item.route),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
