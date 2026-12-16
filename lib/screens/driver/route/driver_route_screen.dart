import 'package:material_ui/material_ui.dart';

class DriverRouteScreen extends StatelessWidget {
  const DriverRouteScreen({super.key});

  static const label = 'Route';
  static const icon = Icons.route_outlined;
  static const selectedIcon = Icons.route_rounded;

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
