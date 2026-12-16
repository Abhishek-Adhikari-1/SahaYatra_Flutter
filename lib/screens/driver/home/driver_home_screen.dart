import 'package:material_ui/material_ui.dart';

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});

  static const label = 'Home';
  static const icon = Icons.home_outlined;
  static const selectedIcon = Icons.home_rounded;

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
