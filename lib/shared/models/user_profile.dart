/// Information about the logged-in user. Shared across features.
class UserProfile {
  const UserProfile({required this.id, required this.displayName, this.email});

  final String id;
  final String displayName;
  final String? email;

  /// First word of the display name, used in greetings.
  /// Falls back to "there" if the name is empty.
  String get firstName {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) return 'there';
    return trimmed.split(RegExp(r'\s+')).first;
  }
}
