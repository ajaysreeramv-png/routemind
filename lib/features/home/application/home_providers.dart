import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/home_repository.dart';

/// Provides the Home data source. Tests and the backend phase can override this.
final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return const MockHomeRepository();
});

/// Loads the Home content. Call ref.invalidate(homeContentProvider) to retry.
final homeContentProvider = FutureProvider<HomeContent>((ref) {
  return ref.watch(homeRepositoryProvider).fetchHomeContent();
});
