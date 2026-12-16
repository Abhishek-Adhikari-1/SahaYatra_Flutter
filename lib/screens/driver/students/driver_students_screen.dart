import 'package:material_ui/material_ui.dart';

class DriverStudentsScreen extends StatelessWidget {
  const DriverStudentsScreen({super.key});

  static const label = 'Students';
  static const icon = Icons.groups_outlined;
  static const selectedIcon = Icons.groups_rounded;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Driver $label Screen',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
