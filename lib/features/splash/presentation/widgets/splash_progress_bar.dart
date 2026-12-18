import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';

/// 48 x 4 progress bar from Figma node 1:20. The fill grows with [progress].
class SplashProgressBar extends StatelessWidget {
  const SplashProgressBar({super.key, required this.progress});

  final Animation<double> progress;

  static const double width = 48;
  static const double height = 4;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading RouteMind',
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.textOnDark.withValues(alpha: 0.30),
            borderRadius: BorderRadius.circular(999),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: AnimatedBuilder(
              animation: progress,
              builder: (context, child) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: progress.value,
                    heightFactor: 1,
                    child: child,
                  ),
                );
              },
              child: const DecoratedBox(
                decoration: BoxDecoration(color: AppColors.brandTeal),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
