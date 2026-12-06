import 'package:material_ui/material_ui.dart';

class AppLoading extends StatelessWidget {
  const AppLoading({
    super.key,
    this.strokeCap = StrokeCap.round,
    this.strokeWidth = 2,
    this.color,
  });

  final StrokeCap strokeCap;
  final double strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      strokeCap: strokeCap,
      strokeWidth: strokeWidth,
      color: color,
    );
  }
}
