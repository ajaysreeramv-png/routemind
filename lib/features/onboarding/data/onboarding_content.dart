/// Content for one onboarding slide, taken from the Figma Onboarding frame.
class OnboardingSlide {
  const OnboardingSlide({
    required this.tagLabel,
    required this.headline,
    required this.body,
  });

  final String tagLabel;
  final String headline;
  final String body;
}

/// The onboarding content. The Figma frame contains one slide, so the list has one entry.
class OnboardingContent {
  OnboardingContent._();

  static const List<OnboardingSlide> slides = <OnboardingSlide>[
    OnboardingSlide(
      tagLabel: 'AI Exploration',
      headline: 'AI-Powered Exploration',
      body:
          'Let our advanced intelligence discover\n'
          'hidden gems and craft bespoke\n'
          'adventures tailored precisely to your\n'
          'unique travel desires.',
    ),
  ];
}
