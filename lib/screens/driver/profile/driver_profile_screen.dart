import 'package:material_ui/material_ui.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({super.key});

  static const label = 'Profile';
  static const icon = Icons.person_outline_rounded;
  static const selectedIcon = Icons.person_rounded;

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
