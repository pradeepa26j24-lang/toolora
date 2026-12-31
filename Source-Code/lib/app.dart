import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class TooloraApp extends StatelessWidget {
  const TooloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
