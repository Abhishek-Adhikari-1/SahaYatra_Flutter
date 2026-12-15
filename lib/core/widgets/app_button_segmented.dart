import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class AppButtonSegmented<T> extends StatelessWidget {
  const AppButtonSegmented({
    super.key,
    required this.segments,
    required this.selected,
    required this.onSelectionChanged,
    this.showSelectedIcon = true,
    this.multiSelectionEnabled = false,
  });

  final List<ButtonSegment<T>> segments;
  final Set<T> selected;
  final ValueChanged<Set<T>> onSelectionChanged;

  final bool showSelectedIcon;
  final bool multiSelectionEnabled;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<T>(
      segments: segments,
      selected: selected,
      onSelectionChanged: onSelectionChanged,
      showSelectedIcon: showSelectedIcon,
      multiSelectionEnabled: multiSelectionEnabled,
      style: const ButtonStyle(
        shape: WidgetStatePropertyAll<OutlinedBorder>(
          RoundedRectangleBorder(
            borderRadius: AppRadius.all,
          ),
        ),
      ),
    );
  }
}
