import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_profile.dart';

/// The current user.
/// Phase 1 returns a mock user. Phase 14 replaces this with Firebase Auth,
/// so the Home screen (and Profile) never need to change.
final currentUserProvider = Provider<UserProfile>((ref) {
  return const UserProfile(id: 'mock-user', displayName: 'Traveler');
});
