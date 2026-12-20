import 'package:material_ui/material_ui.dart';

class ParentTrackScreen extends StatelessWidget {
  const ParentTrackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Parent Track Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
