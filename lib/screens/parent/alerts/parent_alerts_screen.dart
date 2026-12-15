import 'package:material_ui/material_ui.dart';

class ParentAlertsScreen extends StatelessWidget {
  const ParentAlertsScreen({super.key});

  static const label = "Alerts";
  static const icon = Icons.notifications_outlined;
  static const selectedIcon = Icons.notifications_rounded;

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
