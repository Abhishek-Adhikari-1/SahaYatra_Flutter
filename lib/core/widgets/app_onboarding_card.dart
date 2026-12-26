import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class AppOnboardingCard extends StatelessWidget {
  const AppOnboardingCard({
    super.key,
    required this.icon,
    required this.badge,
    this.size = 220,
  });

  final Widget icon;
  final Widget badge;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final cardSize = size - 44;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: cardSize,
            height: cardSize,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppRadius.hero),
              border: Border.all(
                color: colors.outlineVariant.withValues(
                  alpha: 0.35,
                ),
                width: AppSizes.border,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(
                    alpha: 0.07,
                  ),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: IconTheme.merge(
              data: IconThemeData(size: 72, color: colors.primary),
              child: icon,
            ),
          ),

          Positioned(
            right: AppSpacing.sm,
            bottom: AppSpacing.sm,
            child: _BadgeCard(
              badge: badge,
              colors: colors,
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({required this.badge, required this.colors});

  final Widget badge;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm + 2),
      decoration: BoxDecoration(
        color: colors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: colors.primary,
          width: AppSizes.border * 2,
        ),

        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(
              alpha: 0.14,
            ),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: IconTheme.merge(
        data: IconThemeData(size: 26, color: colors.primary),
        child: badge,
      ),
    );
  }
}
