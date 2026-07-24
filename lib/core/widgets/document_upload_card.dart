import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'pill_tag.dart';

/// The document upload dropzone used across the Request Restructure
/// and Additional Information screens — identical visual pattern
/// (icon, "tap to upload" copy, selected-file state), only the
/// title/badge/helper copy and selected file differ. [isRequired] and
/// [helperText] are optional since not every occurrence shows a
/// Required/Optional badge or helper paragraph (Additional
/// Information's upload section has neither).
class DocumentUploadCard extends StatelessWidget {
  const DocumentUploadCard({
    super.key,
    required this.title,
    this.isRequired,
    this.helperText,
    required this.typeChips,
    required this.placeholderTitle,
    required this.placeholderSubtitle,
    required this.selectedFile,
    required this.onTap,
  });

  final String title;
  final bool? isRequired;
  final String? helperText;
  final List<String> typeChips;
  final String placeholderTitle;
  final String placeholderSubtitle;
  final PlatformFile? selectedFile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: AppTextStyles.titleMedium)),
            if (isRequired != null)
              isRequired! ? const PillTag.required() : const PillTag.optional(),
          ],
        ),
        if (helperText != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(helperText!, style: AppTextStyles.bodySmall),
        ],
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            for (final chip in typeChips) ...[
              PillTag(label: chip),
              const SizedBox(width: AppSpacing.xs),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        InkWell(
          onTap: onTap,
          borderRadius: AppRadius.lgRadius,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppRadius.lgRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: selectedFile == null
                ? _EmptyState(title: placeholderTitle, subtitle: placeholderSubtitle)
                : _SelectedState(file: selectedFile!),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.avatarBackground,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.file_upload_outlined,
            color: AppColors.primary,
            size: 20,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(title, style: AppTextStyles.titleMedium, textAlign: TextAlign.center),
        const SizedBox(height: 2),
        Text(subtitle, style: AppTextStyles.bodySmall, textAlign: TextAlign.center),
      ],
    );
  }
}

class _SelectedState extends StatelessWidget {
  const _SelectedState({required this.file});

  final PlatformFile file;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.errorBackground,
            borderRadius: AppRadius.smRadius,
          ),
          child: const Icon(
            Icons.insert_drive_file_rounded,
            color: AppColors.error,
            size: 20,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            file.name,
            style: AppTextStyles.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 20),
      ],
    );
  }
}
