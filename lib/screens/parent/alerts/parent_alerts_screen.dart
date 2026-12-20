import 'package:material_ui/material_ui.dart';

class ParentAlertsScreen extends StatelessWidget {
  const ParentAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Parent Alerts Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
