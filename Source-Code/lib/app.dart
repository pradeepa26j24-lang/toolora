import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'screens/splash_screen.dart';
import 'services/user_profile_service.dart';
import 'theme/app_theme.dart';

class TooloraApp extends StatelessWidget {
  const TooloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: UserProfileService.instance,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: UserProfileService.instance.themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
