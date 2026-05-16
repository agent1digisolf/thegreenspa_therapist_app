import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Generic placeholder used by every screen stub during migration.
/// Replace with real implementation per `MIGRATION_CHECKLIST.md`.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.subtitle,
    this.nextRoute,
    this.nextLabel,
  });

  final String title;
  final String subtitle;
  final String? nextRoute;
  final String? nextLabel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: AppTextStyles.displaySm),
              const SizedBox(height: 16),
              Text(
                subtitle,
                style: AppTextStyles.bodyLg
                    .copyWith(color: AppColors.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              if (nextRoute != null)
                FilledButton(
                  onPressed: () => context.go(nextRoute!),
                  child: Text(nextLabel ?? 'Next →'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
