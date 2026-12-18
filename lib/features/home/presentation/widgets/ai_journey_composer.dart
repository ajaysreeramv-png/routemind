import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/assets/app_assets.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/primary_button.dart';

/// "AI Journey Composer" card. The prompt is editable, but it is only kept in
/// this widget for now. The AI planner (Phase 6) will read it.
class AiJourneyComposer extends StatefulWidget {
  const AiJourneyComposer({super.key, required this.onPlanTrip});

  final VoidCallback onPlanTrip;

  static const String examplePrompt =
      'I have 5 hours in Chennai. Find peaceful places and good food under \u20B9800.';

  @override
  State<AiJourneyComposer> createState() => _AiJourneyComposerState();
}

class _AiJourneyComposerState extends State<AiJourneyComposer> {
  late final TextEditingController _promptController;

  @override
  void initState() {
    super.initState();
    _promptController = TextEditingController(
      text: AiJourneyComposer.examplePrompt,
    );
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      borderOpacity: 0.3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                AppAssets.homeSparkleIcon,
                width: 20,
                height: 28,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'AI Journey Composer',
                  style: AppTextStyles.cardTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _PromptField(controller: _promptController),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _InfoChip(iconAsset: AppAssets.homeClockIcon, label: '5 hours'),
              _InfoChip(iconAsset: AppAssets.homePinIcon, label: 'Chennai'),
              _InfoChip(
                iconAsset: AppAssets.homeBudgetIcon,
                label: '\u20B9800 budget',
              ),
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: PrimaryButton(
              label: 'Plan my trip',
              onPressed: widget.onPlanTrip,
              expand: false,
              height: 44,
              horizontalPadding: 24,
              trailing: SvgPicture.asset(
                AppAssets.homeArrowIcon,
                width: 18,
                height: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromptField extends StatelessWidget {
  const _PromptField({required this.controller});

  final TextEditingController controller;

  static const double height = 108;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      textField: true,
      label: 'Describe your trip',
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.outline.withValues(alpha: 0.5)),
        ),
        child: TextField(
          controller: controller,
          maxLines: null,
          expands: true,
          textAlignVertical: TextAlignVertical.top,
          style: AppTextStyles.promptText,
          cursorColor: AppColors.brandTeal,
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.fromLTRB(17, 17, 17, 41),
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.iconAsset, required this.label});

  final String iconAsset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.chip,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(iconAsset, width: 14, height: 20),
            const SizedBox(width: 4),
            Text(label, style: AppTextStyles.bodyText),
          ],
        ),
      ),
    );
  }
}
