import 'package:material_ui/material_ui.dart';

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Driver Home Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
