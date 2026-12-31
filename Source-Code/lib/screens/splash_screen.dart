import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../services/user_profile_service.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    _navigationTimer = Timer(const Duration(seconds: 2), _goToNext);
  }

  void _goToNext() {
    if (!mounted) return;
    final nextScreen = UserProfileService.instance.isLoggedIn
        ? const MainShell()
        : const LoginScreen();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => nextScreen),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [AppColors.darkBg, AppColors.darkCard]
                : const [AppColors.cream, AppColors.beige],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                child: Column(
                  children: [
                    const Spacer(),
                    // Toolora Logo Emblem
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary.withValues(alpha: 0.25),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.handyman_rounded,
                        size: 42,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Traditional Tool Illustration Card
                    Container(
                      width: 220,
                      height: 170,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkBeige : AppColors.creamCard,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.beigeBorder,
                        ),
                      ),
                      child: CustomPaint(
                        painter: _TraditionalToolPainter(
                          woodColor: isDark ? AppColors.beige : AppColors.brown,
                          metalColor: theme.colorScheme.primary,
                          accentColor: isDark
                              ? AppColors.darkGreenSoft
                              : AppColors.greenSoft,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      AppConstants.appName,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkGreenSoft
                            : AppColors.greenSoft,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Discover Traditional Tools',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        _navigationTimer?.cancel();
                        _goToNext();
                      },
                      child: Text(
                        'Tap to continue',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TraditionalToolPainter extends CustomPainter {
  const _TraditionalToolPainter({
    required this.woodColor,
    required this.metalColor,
    required this.accentColor,
  });

  final Color woodColor;
  final Color metalColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Soft circular backdrop
    final bgPaint = Paint()..color = accentColor;
    canvas.drawCircle(center, size.shortestSide * 0.44, bgPaint);

    // Traditional wooden handle (angled)
    final handlePaint = Paint()
      ..color = woodColor
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(center.dx - 44, center.dy + 38),
      Offset(center.dx + 22, center.dy - 28),
      handlePaint,
    );

    // Traditional curved sickle / adze blade
    final bladePaint = Paint()
      ..color = metalColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    final bladePath = Path()
      ..moveTo(center.dx + 14, center.dy - 36)
      ..quadraticBezierTo(
        center.dx + 52,
        center.dy - 10,
        center.dx + 32,
        center.dy + 26,
      );
    canvas.drawPath(bladePath, bladePaint);

    // Crossed traditional chisel / mallet accent
    final chiselPaint = Paint()
      ..color = woodColor.withValues(alpha: 0.75)
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(center.dx - 38, center.dy - 28),
      Offset(center.dx + 34, center.dy + 36),
      chiselPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TraditionalToolPainter oldDelegate) {
    return oldDelegate.woodColor != woodColor ||
        oldDelegate.metalColor != metalColor ||
        oldDelegate.accentColor != accentColor;
  }
}
