import 'package:material_ui/material_ui.dart';

class DriverRouteScreen extends StatelessWidget {
  const DriverRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Driver Route Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
