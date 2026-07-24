import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

/// A muted label stacked above a value/description, used twice in the
/// "Request Details" card (Requested Document — bold; Reason —
/// regular weight, matching the design).
class LabeledTextBlock extends StatelessWidget {
  const LabeledTextBlock({super.key, required this.label, required this.value, this.bold = true});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySmall),
        const SizedBox(height: 4),
        Text(value, style: bold ? AppTextStyles.titleMedium : AppTextStyles.bodyLarge),
      ],
    );
  }
}
