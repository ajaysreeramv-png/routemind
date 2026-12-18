import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_text_styles.dart';

/// Greeting block. The first name comes from the user provider, never from a literal.
class GreetingHeader extends StatelessWidget {
  const GreetingHeader({super.key, required this.firstName});

  final String firstName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, $firstName! Where to next?',
          style: AppTextStyles.greetingHeading,
        ),
        const SizedBox(height: 4),
        Text(
          'Your AI-powered travel orchestrator is ready to map your next journey.',
          style: AppTextStyles.bodyText,
        ),
      ],
    );
  }
}
