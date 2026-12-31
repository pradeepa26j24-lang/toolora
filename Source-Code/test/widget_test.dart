import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:toolora/app.dart';
import 'package:toolora/core/data/traditional_tools_data.dart';
import 'package:toolora/models/traditional_tool.dart';
import 'package:toolora/screens/explore_screen.dart';
import 'package:toolora/screens/home_screen.dart';
import 'package:toolora/screens/login_screen.dart';
import 'package:toolora/screens/main_shell.dart';
import 'package:toolora/screens/profile_screen.dart';
import 'package:toolora/screens/register_screen.dart';
import 'package:toolora/screens/saved_screen.dart';
import 'package:toolora/screens/tool_gallery_screen.dart';
import 'package:toolora/services/favorites_service.dart';
import 'package:toolora/services/tool_search_service.dart';
import 'package:toolora/services/user_profile_service.dart';
import 'package:toolora/utils/responsive_layout.dart';
import 'package:toolora/widgets/tool_illustration.dart';

void main() {
  SharedPreferences.setMockInitialValues({});
  testWidgets('Toolora splash screen transitions to login screen', (tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Toolora'), findsOneWidget);
    expect(find.text('Discover Traditional Tools'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('LoginScreen toggles password visibility and logs in', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginScreen()),
    );

    final toggleButton = find.byKey(const Key('toggle_password_visibility'));
    expect(toggleButton, findsOneWidget);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(toggleButton);
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('login_email_field')),
      'user@toolora.app',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'secret123',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Popular Traditional Tools'), findsOneWidget);
  });

  testWidgets('RegisterScreen validates fields and creates account', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: RegisterScreen()),
    );

    final submitButton = find.byKey(const Key('register_submit_button'));
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();
    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('register_name_field')), 'Arjun');
    await tester.enterText(
      find.byKey(const Key('register_email_field')),
      'arjun@toolora.app',
    );
    await tester.enterText(
      find.byKey(const Key('register_password_field')),
      'secret123',
    );
    await tester.enterText(
      find.byKey(const Key('register_confirm_password_field')),
      'mismatch',
    );
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('register_confirm_password_field')),
      'secret123',
    );
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.text('Popular Traditional Tools'), findsOneWidget);
  });

  testWidgets('HomeScreen displays banner, popular tools, and filters search',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('Discover Traditional Tools'), findsOneWidget);
    expect(find.text('Popular Traditional Tools'), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('home_search_field')), 'Pottery');
    await tester.pump();

    expect(find.text("Sakkaram (Potter's Flywheel)"), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsNothing);
  });

  testWidgets('MainShell switches between Home, Explore, Saved, and Profile',
      (tester) async {
    UserProfileService.instance.resetForTest();
    await tester.pumpWidget(
      const MaterialApp(home: MainShell()),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Tools'), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Tools'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Toolora Explorer'), findsOneWidget);
  });

  testWidgets('ExploreScreen lists all 6 tool categories and filters',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ExploreScreen()),
    );

    expect(TraditionalToolsData.categories.length, 6);
    expect(find.text('Agriculture'), findsWidgets);
    expect(find.text('Cooking'), findsWidgets);
    expect(find.text('Carpentry'), findsWidgets);
    expect(find.text('Blacksmith'), findsWidgets);

    final blacksmithChip = find.widgetWithText(ChoiceChip, 'Blacksmith');
    await tester.ensureVisible(blacksmithChip);
    await tester.tap(blacksmithChip);
    await tester.pump();
    expect(find.text('Patrai & Kooru (Forging Anvil & Tongs)'), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsNothing);
  });

  testWidgets('Selecting a category card opens CategoryToolsScreen with tools',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ExploreScreen()),
    );

    await tester.tap(find.text('Agriculture').first);
    await tester.pumpAndSettle();

    expect(find.text('Agriculture Tools'), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsOneWidget);
    expect(find.byType(ToolIllustration), findsWidgets);
  });

  test('ToolSearchService searches by tool name and category', () {
    final byName = ToolSearchService.search(
      TraditionalToolsData.tools,
      'Muram',
    );
    expect(byName.length, 1);
    expect(byName.first.name, 'Muram (Bamboo Winnowing Basket)');

    final byCategory = ToolSearchService.search(
      TraditionalToolsData.tools,
      'Cooking',
    );
    expect(byCategory.length, 4);
  });

  testWidgets('ExploreScreen search filters tools by name or category',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ExploreScreen()),
    );

    await tester.enterText(
      find.byKey(const Key('explore_search_field')),
      'Uli',
    );
    await tester.pump();

    expect(find.text('Uli & Suththi (Wood Chisel & Mallet)'), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsNothing);
  });

  test('TraditionalToolsData contains at least 20 Indian tools with materials and users',
      () {
    expect(TraditionalToolsData.tools.length, greaterThanOrEqualTo(20));
    for (final tool in TraditionalToolsData.tools) {
      expect(tool.name.trim(), isNotEmpty);
      expect(tool.category.trim(), isNotEmpty);
      expect(tool.description.trim(), isNotEmpty);
      expect(tool.materials.trim(), isNotEmpty);
      expect(tool.users.trim(), isNotEmpty);
      expect(tool.imageUrl.startsWith('https://'), isTrue);
      expect(TraditionalToolsData.interestingFacts[tool.id], isNotNull);
      expect(TraditionalToolsData.factFor(tool).trim(), isNotEmpty);
    }
  });

  testWidgets('Tapping a tool opens ToolDetailScreen with history and uses',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -150));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aruval (Hand Sickle)'));
    await tester.pumpAndSettle();

    expect(find.text('Description'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(find.text('History & Heritage'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -250));
    await tester.pumpAndSettle();
    expect(find.text('Traditional Uses'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -250));
    await tester.pumpAndSettle();
    expect(find.text('Interesting Fact'), findsOneWidget);
  });

  testWidgets('Heart button saves and unsaves tools in SavedScreen',
      (tester) async {
    FavoritesService.instance.clearForTest();
    await tester.pumpWidget(
      const MaterialApp(home: MainShell()),
    );

    final heartFinder = find.byKey(const Key('heart_button_aruval-sickle'));
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    await tester.tap(heartFinder);
    await tester.pump();

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Aruval (Hand Sickle)'), findsOneWidget);

    await tester.tap(find.byKey(const Key('heart_button_aruval-sickle')));
    await tester.pumpAndSettle();
    expect(find.text('No saved tools yet'), findsOneWidget);
  });

  testWidgets('ToolGalleryScreen displays fullscreen photo and zoom controls',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ToolGalleryScreen()),
    );

    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.textContaining('1.0x'), findsOneWidget);

    await tester.tap(find.byKey(const Key('gallery_zoom_in')));
    await tester.pump();
    expect(find.textContaining('1.5x'), findsOneWidget);

    await tester.tap(find.byKey(const Key('gallery_zoom_reset')));
    await tester.pump();
    expect(find.textContaining('1.0x'), findsOneWidget);
  });

  testWidgets('SavedScreen displays favourite tools with pictures and gallery',
      (tester) async {
    FavoritesService.instance.clearForTest();
    await FavoritesService.instance.toggleFavorite('aruval-sickle');
    await FavoritesService.instance.toggleFavorite('ammikallu-grinder');

    await tester.pumpWidget(
      const MaterialApp(home: SavedScreen()),
    );

    expect(find.text('Saved Collection'), findsOneWidget);
    expect(find.text('2 favourite tools'), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsOneWidget);
    expect(find.text('Ammikallu (Flat Grinding Stone)'), findsOneWidget);
    expect(find.byType(ToolIllustration), findsNWidgets(2));
    expect(find.byKey(const Key('saved_view_gallery_button')), findsOneWidget);
  });

  testWidgets('ProfileScreen displays user info, settings, and edits profile',
      (tester) async {
    UserProfileService.instance.resetForTest();
    await tester.pumpWidget(
      const MaterialApp(home: ProfileScreen()),
    );

    expect(find.text('Toolora Explorer'), findsOneWidget);
    expect(find.text('explorer@toolora.app'), findsOneWidget);
    expect(find.text('Account Settings'), findsOneWidget);
    expect(find.text('Dark Mode'), findsOneWidget);

    await tester.tap(find.byKey(const Key('profile_edit_button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('edit_profile_name_field')),
      'Kavya Artisan',
    );
    await tester.tap(find.byKey(const Key('edit_profile_save_button')));
    await tester.pumpAndSettle();

    expect(find.text('Kavya Artisan'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profile_about_tile')));
    await tester.pumpAndSettle();

    expect(find.text('Our Purpose'), findsOneWidget);
    expect(find.text('Why Traditional Heritage Matters'), findsOneWidget);
  });

  testWidgets('All major navigation routes and buttons connect end-to-end',
      (tester) async {
    UserProfileService.instance.resetForTest();
    await tester.pumpWidget(const MaterialApp(home: MainShell()));

    // Home banner navigates to Explore tab
    await tester.tap(find.text('Discover Traditional Tools'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Tools'), findsOneWidget);

    // Home gallery button opens ToolGalleryScreen
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('home_gallery_button')));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Profile logout returns to LoginScreen
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profile_logout_button')));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('ToolIllustration renders loading indicator and placeholder fallback',
      (tester) async {
    final sample = TraditionalToolsData.tools.first;
    final emptyUrlTool = TraditionalTool(
      id: sample.id,
      name: sample.name,
      category: sample.category,
      region: sample.region,
      description: sample.description,
      primaryUse: sample.primaryUse,
      materials: sample.materials,
      users: sample.users,
      imageUrl: '',
      icon: sample.icon,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              ToolIllustration(tool: sample, size: 140),
              ToolIllustration(tool: emptyUrlTool, size: 140),
            ],
          ),
        ),
      ),
    );

    await tester.pump();

    // Both empty-URL and offline/error network images render the placeholder safely
    expect(find.byType(ToolIllustration), findsNWidgets(2));
    expect(find.text(sample.category), findsNWidgets(2));

    // Verify loadingBuilder returns a CircularProgressIndicator while chunks load
    final image = tester.widget<Image>(find.byType(Image));
    final loadingWidget = image.loadingBuilder!(
      tester.element(find.byType(Image)),
      const SizedBox.shrink(),
      const ImageChunkEvent(cumulativeBytesLoaded: 50, expectedTotalBytes: 100),
    );
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: loadingWidget)));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('ResponsiveLayout adapts to compact phone and tablet sizes',
      (tester) async {
    expect(ResponsiveLayout.gridColumns(320), 2);
    expect(ResponsiveLayout.gridColumns(640), 3);
    expect(ResponsiveLayout.gridColumns(960), 4);

    // Compact Android phone (320x568)
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.text('Welcome back!'), findsOneWidget);

    // Tablet (800x1024)
    await tester.binding.setSurfaceSize(const Size(800, 1024));
    await tester.pumpAndSettle();
    expect(find.text('Popular Traditional Tools'), findsOneWidget);
  });

  test('SharedPreferences persists login details, login status, and saved tools',
      () async {
    SharedPreferences.setMockInitialValues({});
    UserProfileService.instance.resetForTest();
    FavoritesService.instance.clearForTest();

    await UserProfileService.instance.saveLoginSession(
      name: 'Meera',
      email: 'meera@toolora.app',
    );
    await FavoritesService.instance.toggleFavorite('aruval-sickle');

    // Reset in-memory state and reload from SharedPreferences
    UserProfileService.instance.resetForTest();
    FavoritesService.instance.clearForTest();
    await UserProfileService.instance.load();
    await FavoritesService.instance.load();

    expect(UserProfileService.instance.isLoggedIn, isTrue);
    expect(UserProfileService.instance.name, 'Meera');
    expect(UserProfileService.instance.email, 'meera@toolora.app');
    expect(FavoritesService.instance.isFavorite('aruval-sickle'), isTrue);

    await UserProfileService.instance.logout();
    await UserProfileService.instance.load();
    expect(UserProfileService.instance.isLoggedIn, isFalse);
  });

  testWidgets('Complete Toolora application flow passes end-to-end',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    UserProfileService.instance.resetForTest();
    FavoritesService.instance.clearForTest();

    await tester.pumpWidget(const TooloraApp());

    // 1. Splash -> Login
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);

    // 2. Login -> MainShell (Home)
    await tester.enterText(
      find.byKey(const Key('login_email_field')),
      'artisan@toolora.app',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'toolora123',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back!'), findsOneWidget);

    // 3. Save a tool & verify Saved tab
    await tester.tap(find.byKey(const Key('heart_button_aruval-sickle')));
    await tester.pump();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Collection'), findsOneWidget);
    expect(find.text('Aruval (Hand Sickle)'), findsOneWidget);

    // 4. Open ToolDetailScreen -> ToolGalleryScreen
    await tester.tap(find.text('Aruval (Hand Sickle)'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('detail_image_fullscreen_trigger')));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 5. Explore -> CategoryToolsScreen
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cooking').first);
    await tester.pumpAndSettle();
    expect(find.text('Cooking Tools'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 6. Profile -> About Toolora -> Logout
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('artisan@toolora.app'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profile_about_tile')));
    await tester.pumpAndSettle();
    expect(find.text('Why Traditional Heritage Matters'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('profile_logout_button')));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
  });
}
