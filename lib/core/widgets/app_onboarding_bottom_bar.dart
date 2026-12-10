import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.page),
        child: child,
      ),
    );
  }
}
