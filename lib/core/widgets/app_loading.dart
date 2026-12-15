import 'package:m3e_loading_indicator/m3e_loading_indicator.dart';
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

class AppLoadingM3E extends StatelessWidget {
  const AppLoadingM3E({super.key});

  @override
  Widget build(BuildContext context) {
    return const M3ELoadingIndicator();
  }
}
