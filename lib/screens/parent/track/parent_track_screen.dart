import 'package:material_ui/material_ui.dart';

class ParentTrackScreen extends StatelessWidget {
  const ParentTrackScreen({super.key});

  static const label = "Track";
  static const icon = Icons.location_on_outlined;
  static const selectedIcon = Icons.location_on_rounded;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Parent $label Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
