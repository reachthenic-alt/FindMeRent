import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/section_placeholder.dart';

/// Placeholder screen for the /register route (rendered outside AppShell).
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to Home',
          onPressed: () => context.go('/'),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: SafeArea(
        child: SectionPlaceholder(
          title: 'Create Account',
          description: 'Account registration is not implemented yet.',
          icon: Icons.person_add_outlined,
          primaryActionLabel: 'Go to Login',
          onPrimaryAction: () => context.go('/login'),
        ),
      ),
    );
  }
}
