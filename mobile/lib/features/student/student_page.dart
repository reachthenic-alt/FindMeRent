import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/section_placeholder.dart';

/// Placeholder screen for the /student route.
class StudentPage extends StatelessWidget {
  const StudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionPlaceholder(
      title: 'Student Portal',
      description: 'Student accommodation features will be added here.',
      icon: Icons.school_outlined,
    );
  }
}
