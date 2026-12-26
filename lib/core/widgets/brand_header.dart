import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({
    super.key,
    required this.padding,
    required this.builder,
    this.glyphs = const [],
  });

  final EdgeInsets padding;
  final Widget Function(BuildContext context, Color foreground) builder;

  // Static background icons: [icon, alignment, size, angle]
  final List<(Widget, Alignment, double, double)> glyphs;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final background = dark ? colors.primaryContainer : colors.primary;
    final foreground = dark ? colors.onPrimaryContainer : colors.onPrimary;
    final corners = const BorderRadius.vertical(bottom: Radius.circular(24));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: corners,
      ),
      child: ClipRRect(
        borderRadius: corners,
        child: Stack(
          children: [
            // Static background icons
            if (glyphs.isNotEmpty)
              Positioned.fill(
                child: IgnorePointer(
                  child: ExcludeSemantics(
                    child: Stack(
                      children: [
                        for (final (icon, alignment, size, angle) in glyphs)
                          Align(
                            alignment: alignment,
                            child: Transform.rotate(
                              angle: angle,
                              child: IconTheme.merge(
                                data: IconThemeData(
                                  size: size,
                                  color: foreground.withValues(
                                    alpha: AppOpacity.headerGlyph,
                                  ),
                                ),
                                child: icon,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

            // Content
            SafeArea(
              bottom: false,
              child: Padding(
                padding: padding,
                child: SizedBox(
                  width: double.infinity,
                  child: builder(context, foreground),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
