import 'package:material_ui/material_ui.dart';

/// Shows a short message for actions that arrive in a later development phase.
/// Use this instead of leaving a button that does nothing.
void showComingSoon(BuildContext context, String featureName) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$featureName is coming soon.')));
}
