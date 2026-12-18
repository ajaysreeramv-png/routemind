import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';

/// Page indicator from the Figma design: an active 32x8 pill and 8px dots.
class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this.count,
    required this.activeIndex,
  }) : assert(count > 0),
       assert(activeIndex >= 0 && activeIndex < count);

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < count; i++) {
      if (i > 0) {
        children.add(const SizedBox(width: 4));
      }
      children.add(_Dot(active: i == activeIndex));
    }

    return Semantics(
      label: 'Page ${activeIndex + 1} of $count',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    if (active) {
      return Container(
        width: 32,
        height: 8,
        decoration: BoxDecoration(
          color: AppColors.ink,
          borderRadius: BorderRadius.circular(999),
        ),
      );
    }
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: AppColors.textOnDark,
        shape: BoxShape.circle,
      ),
    );
  }
}
