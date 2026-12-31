import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/favorites_service.dart';
import 'services/user_profile_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    UserProfileService.instance.load(),
    FavoritesService.instance.load(),
  ]);
  runApp(const TooloraApp());
}
