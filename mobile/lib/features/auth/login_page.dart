import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/section_placeholder.dart';

/// Placeholder screen for the /login route (rendered outside AppShell).
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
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
          title: 'Account Login',
          description: 'Authentication is not implemented yet.',
          icon: Icons.login,
          primaryActionLabel: 'Go to Register',
          onPrimaryAction: () => context.go('/register'),
        ),
      ),
    );
  }
}
