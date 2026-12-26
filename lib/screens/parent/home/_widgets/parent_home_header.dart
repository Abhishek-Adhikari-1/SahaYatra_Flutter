import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class ParentHomeHeader extends StatelessWidget {
  const ParentHomeHeader({super.key, required this.firstName});

  final String firstName;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final compact = MediaQuery.sizeOf(context).width < 360;
    final nameStyle = compact
        ? theme.textTheme.headlineSmall
        : theme.textTheme.headlineMedium;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          flex: compact ? 3 : 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$_greeting,',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      firstName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: nameStyle?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text('👋', style: nameStyle),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          flex: 2,
          child: SvgPicture.asset(
            AppAssets.school,
            width: 180,
            excludeFromSemantics: true,
          ),
        ),
      ],
    );
  }
}
