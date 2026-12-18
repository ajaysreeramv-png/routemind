/// A trip the user has completed, shown in the Home "Recent trips" section.
class RecentTrip {
  const RecentTrip({
    required this.id,
    required this.title,
    required this.statusLabel,
    required this.stopCount,
    required this.spentInr,
  });

  final String id;
  final String title;
  final String statusLabel;
  final int stopCount;
  final int spentInr;
}
