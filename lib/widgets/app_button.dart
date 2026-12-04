import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const new({
    super.key,
    required this.labelText,
    required this.onPressed,
    this.isLoading = false,
  });

  final String labelText;
  final VoidCallback? onPressed;
  final bool isLoading;

  Widget _spin() => SizedBox(
    width: 22,
    height: 22,
    child: CircularProgressIndicator(
      strokeWidth: 2.5,
      color: Colors.white,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: isLoading ? _spin() : Text(labelText),
    );
  }
}
