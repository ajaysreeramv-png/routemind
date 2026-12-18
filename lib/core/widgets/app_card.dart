import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';

/// White card with a thin border and soft shadow, used across the Home design.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderOpacity = 0.2,
    this.radius = 12,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderOpacity;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: borderRadius,
        border: Border.all(
          color: AppColors.outline.withValues(alpha: borderOpacity),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
