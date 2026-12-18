import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  // ProviderScope stores app state (Riverpod). It must wrap the whole app.
  runApp(const ProviderScope(child: RouteMindApp()));
}
