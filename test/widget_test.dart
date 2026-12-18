import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:routemind/app/app.dart';
import 'package:routemind/app/router/app_router.dart';
import 'package:routemind/app/router/app_routes.dart';
import 'package:routemind/core/widgets/state_views.dart';
import 'package:routemind/features/home/application/home_providers.dart';
import 'package:routemind/features/home/data/home_repository.dart';
import 'package:routemind/features/onboarding/data/onboarding_repository.dart';
import 'package:routemind/features/onboarding/presentation/onboarding_screen.dart';
import 'package:routemind/features/splash/presentation/splash_screen.dart';
import 'package:routemind/shared/models/user_profile.dart';
import 'package:routemind/shared/providers/user_provider.dart';

/// Repository that always fails, used to test the error state.
class FailingHomeRepository implements HomeRepository {
  const FailingHomeRepository();

  @override
  Future<HomeContent> fetchHomeContent() async {
    throw Exception('network unavailable');
  }
}

/// Repository with no content, used to test the empty states.
class EmptyHomeRepository implements HomeRepository {
  const EmptyHomeRepository();

  @override
  Future<HomeContent> fetchHomeContent() async {
    return const HomeContent(
      nearbyDestinations: [],
      popularPlaces: [],
      recentTrips: [],
    );
  }
}

/// Sets or clears the "onboarding completed" flag in the test's storage.
Future<void> setOnboardingCompleted(WidgetTester tester, bool completed) async {
  await tester.runAsync(() async {
    final prefs = await SharedPreferences.getInstance();
    if (completed) {
      await prefs.setBool(OnboardingRepository.completedKey, true);
    } else {
      await prefs.remove(OnboardingRepository.completedKey);
    }
  });
}

Future<bool?> readOnboardingCompleted(WidgetTester tester) async {
  return tester.runAsync<bool?>(() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(OnboardingRepository.completedKey);
  });
}

/// Unmounts the app so any pending splash timer is cancelled before the test ends.
Future<void> unmountApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
}

/// Starts the app directly on the Home route with optional provider overrides.
Future<void> pumpHome(
  WidgetTester tester, {
  List<Override> overrides = const [],
}) async {
  appRouter.go(AppRoutes.home);
  await tester.pumpWidget(
    ProviderScope(overrides: overrides, child: const RouteMindApp()),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    // Tests run without relying on network font downloads.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    // The router is a shared global, so every test starts on the splash route.
    appRouter.go(AppRoutes.splash);
  });

  testWidgets('Splash shows branding, tagline, compass icon, and version', (
    tester,
  ) async {
    await setOnboardingCompleted(tester, false);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
    await tester.pump();

    expect(find.text('RouteMind'), findsOneWidget);
    expect(find.text('Explore smarter. Travel better.'), findsOneWidget);
    expect(find.text('v2.4.0'), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
    expect(find.text('Continue (temporary)'), findsNothing);

    await unmountApp(tester);
  });

  testWidgets('Compass SVG renders at 48 x 48 on the splash screen', (
    tester,
  ) async {
    await setOnboardingCompleted(tester, false);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
    await tester.pump();

    expect(find.byType(SvgPicture), findsOneWidget);
    expect(tester.getSize(find.byType(SvgPicture)), const Size(48, 48));

    await unmountApp(tester);
  });

  testWidgets(
    'First launch: Splash waits about 2.5 seconds, then opens Onboarding',
    (tester) async {
      await setOnboardingCompleted(tester, false);
      await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
      await tester.pump();

      await tester.pump(const Duration(milliseconds: 2400));
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.text('Get Started'), findsNothing);

      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();

      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.textContaining('Hello, Traveler!'), findsNothing);

      await unmountApp(tester);
    },
  );

  testWidgets('Returning user: Splash goes straight to Home', (tester) async {
    await setOnboardingCompleted(tester, true);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
    await tester.pump();

    await tester.pump(const Duration(milliseconds: 2700));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.textContaining('Hello, Traveler!'), findsOneWidget);

    await unmountApp(tester);
  });

  testWidgets(
    'Onboarding shows the single slide, Skip, Get Started, and the tag',
    (tester) async {
      await setOnboardingCompleted(tester, false);
      await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
      await tester.pump();

      appRouter.go(AppRoutes.onboarding);
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('RouteMind'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('AI-Powered Exploration'), findsOneWidget);
      expect(
        find.textContaining('Let our advanced intelligence discover'),
        findsOneWidget,
      );
      expect(find.text('AI Exploration'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      await unmountApp(tester);
    },
  );

  testWidgets('Get Started saves completion and opens Home', (tester) async {
    await setOnboardingCompleted(tester, false);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
    await tester.pump();

    appRouter.go(AppRoutes.onboarding);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.textContaining('Hello, Traveler!'), findsOneWidget);
    expect(await readOnboardingCompleted(tester), isTrue);

    await unmountApp(tester);
  });

  testWidgets('Skip also saves completion and opens Home', (tester) async {
    await setOnboardingCompleted(tester, false);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
    await tester.pump();

    appRouter.go(AppRoutes.onboarding);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.textContaining('Hello, Traveler!'), findsOneWidget);
    expect(await readOnboardingCompleted(tester), isTrue);

    await unmountApp(tester);
  });

  testWidgets('Leaving Splash early cancels the pending navigation', (
    tester,
  ) async {
    await setOnboardingCompleted(tester, false);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Dispose the splash before its timer fires.
    await unmountApp(tester);
    await tester.pump(const Duration(seconds: 3));

    expect(tester.takeException(), isNull);
    expect(find.text('Get Started'), findsNothing);
    expect(find.textContaining('Hello, Traveler!'), findsNothing);
  });

  testWidgets(
    'Onboarding lays out without overflow on small and large phones',
    (tester) async {
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await setOnboardingCompleted(tester, false);

      const sizes = <Size>[Size(320, 568), Size(360, 800), Size(412, 915)];

      for (final size in sizes) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;

        await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));
        appRouter.go(AppRoutes.onboarding);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull, reason: 'overflow at $size');
        expect(find.text('Get Started'), findsOneWidget);

        await unmountApp(tester);
      }
    },
  );

  testWidgets(
    'Home shows the greeting from the user provider and every section',
    (tester) async {
      await pumpHome(
        tester,
        overrides: [
          currentUserProvider.overrideWithValue(
            const UserProfile(id: 'test-user', displayName: 'Maya Rao'),
          ),
        ],
      );

      expect(find.textContaining('Hello, Maya!'), findsOneWidget);
      expect(find.textContaining('Hello, Traveler!'), findsNothing);
      expect(find.text('Explore nearby destinations'), findsOneWidget);
      expect(find.text('Popular places'), findsOneWidget);
      expect(find.text('Recent trips'), findsOneWidget);
      expect(find.text('Mahabalipuram'), findsOneWidget);
      expect(find.text('Pondicherry'), findsOneWidget);
      expect(find.text('Kodaikanal'), findsOneWidget);
      expect(find.text('Kapaleeshwarar Temple'), findsOneWidget);
      expect(find.text('Marina Beach Walk'), findsOneWidget);
      expect(find.text('Chennai Heritage & Food Trail'), findsOneWidget);
      expect(
        find.text('Completed 2 days ago \u2022 5 stops, \u20B9750 spent'),
        findsOneWidget,
      );
      expect(find.text('Plan my trip'), findsOneWidget);
      expect(find.text('View Itinerary'), findsOneWidget);
      expect(find.text('See all'), findsNWidgets(2));
      expect(find.text('History'), findsOneWidget);
      expect(find.byType(Image), findsNWidgets(5));
      expect(find.byType(SvgPicture), findsWidgets);

      // Bottom navigation is added in Phase 5, so its labels must not appear yet.
      expect(find.text('Itinerary'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Plan my trip shows a coming-soon message instead of doing nothing',
    (tester) async {
      await pumpHome(tester);

      await tester.tap(find.text('Plan my trip'));
      await tester.pump();

      expect(find.text('AI trip planning is coming soon.'), findsOneWidget);
    },
  );

  testWidgets('Home shows a loading indicator before content arrives', (
    tester,
  ) async {
    appRouter.go(AppRoutes.home);
    await tester.pumpWidget(const ProviderScope(child: RouteMindApp()));

    expect(find.byType(LoadingState), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Popular places'), findsOneWidget);
  });

  testWidgets('Home shows an error state with Retry when loading fails', (
    tester,
  ) async {
    await pumpHome(
      tester,
      overrides: [
        homeRepositoryProvider.overrideWithValue(const FailingHomeRepository()),
      ],
    );

    expect(
      find.text("We couldn't load your travel ideas right now."),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Retry'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home shows empty-state messages when there is no content', (
    tester,
  ) async {
    await pumpHome(
      tester,
      overrides: [
        homeRepositoryProvider.overrideWithValue(const EmptyHomeRepository()),
      ],
    );

    expect(find.text('No nearby destinations yet.'), findsOneWidget);
    expect(find.text('No popular places yet.'), findsOneWidget);
    expect(find.text('No recent trips yet.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home lays out without overflow on common phone sizes', (
    tester,
  ) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const sizes = <Size>[Size(320, 568), Size(360, 800), Size(412, 915)];

    for (final size in sizes) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await pumpHome(tester);

      expect(tester.takeException(), isNull, reason: 'overflow at $size');
      expect(find.text('Plan my trip'), findsOneWidget);

      await unmountApp(tester);
    }
  });
}
