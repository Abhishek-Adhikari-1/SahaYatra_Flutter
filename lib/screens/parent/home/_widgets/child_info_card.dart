import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/core/utils/string_utils.dart';

class ChildInfoCard extends StatelessWidget {
  const ChildInfoCard({
    super.key,
    required this.name,
    required this.grade,
    required this.section,
    required this.school,
  });

  final String name;
  final int grade;
  final String section;
  final String school;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isLightMode = theme.brightness == Brightness.light;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),

      decoration: BoxDecoration(
        color: isLightMode
            ? colors.surfaceContainerLowest
            : colors.surfaceContainerHigh,

        borderRadius: AppRadius.all,

        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.4)),
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: (AppSizes.control / 2) + 4,
            backgroundColor: colors.secondaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            child: Text(getInitials(name)),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),

                Text('Grade $grade · Section $section'),

                Text(
                  school,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
