import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/section_placeholder.dart';

/// Placeholder screen for the /landlord route.
class LandlordPage extends StatelessWidget {
  const LandlordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionPlaceholder(
      title: 'Landlord Portal',
      description: 'Landlord listing and property tools will be added here.',
      icon: Icons.apartment_outlined,
    );
  }
}
