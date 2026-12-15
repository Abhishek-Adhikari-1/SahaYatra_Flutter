import 'package:material_ui/material_ui.dart';

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  static const label = "Home";
  static const icon = Icons.home_outlined;
  static const selectedIcon = Icons.home_rounded;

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
