import 'package:material_ui/material_ui.dart';

class DriverStudentsScreen extends StatelessWidget {
  const DriverStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Driver Students Screen",
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
