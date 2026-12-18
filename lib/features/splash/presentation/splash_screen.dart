import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../onboarding/application/onboarding_providers.dart';
import 'widgets/splash_background.dart';
import 'widgets/splash_glass_orb.dart';
import 'widgets/splash_progress_bar.dart';

/// Splash screen built from the Figma frame "Splash Screen" (390 x 884).
///
/// Shows the branding for [displayDuration]. On first launch it then opens
/// Onboarding; on later launches it opens Home.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  /// How long the splash stays visible before navigating on.
  static const Duration displayDuration = Duration(milliseconds: 2500);

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progressController;
  Timer? _navigationTimer;
  bool _timerElapsed = false;
  bool _navigated = false;
  String? _destination;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: SplashScreen.displayDuration,
    )..forward();

    _navigationTimer = Timer(SplashScreen.displayDuration, () {
      _timerElapsed = true;
      _maybeNavigate();
    });

    _resolveDestination();
  }

  Future<void> _resolveDestination() async {
    final repository = ref.read(onboardingRepositoryProvider);

    var completed = false;
    try {
      completed = await repository.isCompleted();
    } catch (error) {
      // A storage problem must never trap the user on the splash screen.
      debugPrint('RouteMind: could not read onboarding state. $error');
    }

    if (!mounted) return;
    _destination = completed ? AppRoutes.home : AppRoutes.onboarding;
    _maybeNavigate();
  }

  void _maybeNavigate() {
    final destination = _destination;
    if (!mounted || _navigated || !_timerElapsed || destination == null) {
      return;
    }
    _navigated = true;
    context.go(destination);
  }

  @override
  void dispose() {
    // Cancel the pending navigation so it cannot fire after the screen is gone.
    _navigationTimer?.cancel();
    _navigationTimer = null;
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: SplashBackground()),
          SafeArea(
            child: Stack(
              children: [
                // Figma centers the brand block at about 47% of the frame height.
                const Align(
                  alignment: Alignment(0, -0.056),
                  child: _BrandBlock(),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 56,
                  child: _Footer(progress: _progressController),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandBlock extends StatelessWidget {
  const _BrandBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SplashGlassOrb(),
        // Figma: the orb block is 104px tall (96px orb plus 8px spacing).
        const SizedBox(height: 8),
        // Figma: the heading starts 16px below the orb block.
        const SizedBox(height: 16),
        Text(
          'RouteMind',
          style: AppTextStyles.splashTitle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Opacity(
          opacity: 0.9,
          child: Text(
            'Explore smarter. Travel better.',
            style: AppTextStyles.tagline,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SplashProgressBar(progress: progress),
        const SizedBox(height: 16),
        Opacity(
          opacity: 0.6,
          child: Text('v2.4.0', style: AppTextStyles.versionLabel),
        ),
      ],
    );
  }
}
