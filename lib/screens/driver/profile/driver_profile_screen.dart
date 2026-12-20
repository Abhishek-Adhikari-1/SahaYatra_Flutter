import 'package:material_ui/material_ui.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Driver Profile Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
