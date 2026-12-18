import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// Button from the Figma design: navy background, radius 8, DM Sans 16.
/// Full width and 56px tall by default. Set expand to false for a compact
/// button, and use trailing for an icon after the label.
/// Pass a null [onPressed] to show the disabled state.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor = AppColors.navy,
    this.foregroundColor = AppColors.white,
    this.height = 56,
    this.horizontalPadding = 0,
    this.expand = true,
    this.trailing,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final double height;
  final double horizontalPadding;
  final bool expand;
  final Widget? trailing;

  static const double radius = 8;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: AppTextStyles.buttonLabel.copyWith(color: foregroundColor),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );

    final sized = expand
        ? SizedBox(
            width: double.infinity,
            height: height,
            child: Center(
              child: FittedBox(fit: BoxFit.scaleDown, child: content),
            ),
          )
        : SizedBox(
            height: height,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Center(
                child: FittedBox(fit: BoxFit.scaleDown, child: content),
              ),
            ),
          );

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 4),
            blurRadius: 6,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 2),
            blurRadius: 4,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Material(
        color: isEnabled
            ? backgroundColor
            : backgroundColor.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: onPressed, child: sized),
      ),
    );
  }
}
