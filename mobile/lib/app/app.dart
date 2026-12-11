import 'package:material_ui/material_ui.dart';

import 'router.dart';
import 'theme/app_theme.dart';

class FindMeRentApp extends StatelessWidget {
  const FindMeRentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'FindMeRent',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}