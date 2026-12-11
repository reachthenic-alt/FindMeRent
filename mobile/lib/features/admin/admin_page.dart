import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/section_placeholder.dart';

/// Placeholder screen for the /admin route.
class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionPlaceholder(
      title: 'Admin Portal',
      description: 'Platform administration tools will be added here.',
      icon: Icons.admin_panel_settings_outlined,
    );
  }
}
