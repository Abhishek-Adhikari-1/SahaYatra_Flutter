import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/core/widgets/app_loading.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.labelText,
    required this.onPressed,
    this.isLoading = false,
    this.loadingText = "Loading...",
  });

  final String labelText;
  final VoidCallback? onPressed;
  final bool isLoading;
  final String loadingText;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size(160, 50),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.all,
        ),
      ),
      child: isLoading
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: AppLoading(
                    strokeWidth: 3,
                  ),
                ),
                const SizedBox(width: 10),
                Text(loadingText),
              ],
            )
          : Text(labelText),
    );
  }
}
