import 'package:material_ui/material_ui.dart';

class ParentProfileScreen extends StatelessWidget {
  const ParentProfileScreen({super.key});

  static const label = "Profile";
  static const icon = Icons.person_outline_rounded;
  static const selectedIcon = Icons.person_rounded;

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
