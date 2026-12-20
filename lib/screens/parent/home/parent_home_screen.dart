import 'package:material_ui/material_ui.dart';

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Parent Home Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
