import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';
import '../application/onboarding_providers.dart';
import '../data/onboarding_content.dart';
import 'widgets/onboarding_illustration.dart';
import 'widgets/onboarding_page_indicator.dart';

/// Onboarding screen from the Figma frame.
/// Supports smaller screens through a scrollable layout.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _isSaving = false;

  Future<void> _finish() async {
    if (_isSaving) return;

    setState(() => _isSaving = true);

    try {
      await ref.read(onboardingRepositoryProvider).markCompleted();
    } catch (error) {
      debugPrint('RouteMind: could not save onboarding state. $error');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Couldn't save your progress. Onboarding may appear again next time.",
            ),
          ),
        );
      }
    }

    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final slide = OnboardingContent.slides.first;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxHeight < 650;

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: _TopBar(onSkip: _isSaving ? null : _finish),
                      ),
                      SizedBox(height: compact ? 24 : 40),
                      OnboardingIllustration(tagLabel: slide.tagLabel),
                      SizedBox(height: compact ? 24 : 40),
                      Text(
                        slide.headline,
                        style: AppTextStyles.onboardingHeading,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          slide.body,
                          style: AppTextStyles.bodyText,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: compact ? 28 : 40),
                      OnboardingPageIndicator(
                        count: OnboardingContent.slides.length,
                        activeIndex: 0,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: 'Get Started',
                        onPressed: _isSaving ? null : _finish,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onSkip});

  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        Text('RouteMind', style: AppTextStyles.wordmark),
        TextButton(
          onPressed: onSkip,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: AppColors.textBody,
          ),
          child: Text('Skip', style: AppTextStyles.skipLabel),
        ),
      ],
    );
  }
}
