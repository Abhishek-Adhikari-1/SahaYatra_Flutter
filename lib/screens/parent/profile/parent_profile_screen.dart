import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';

class ParentProfileScreen extends StatelessWidget {
  const ParentProfileScreen({super.key});

  static const label = "Profile";
  static const icon = Icons.person_outline_rounded;
  static const selectedIcon = Icons.person_rounded;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Parent $label Screen",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          TextButton(
            onPressed: () => context.pushNamed(AppRoute.parentProfileEdit.name),
            child: const Text('Edit profile'),
          ),
        ],
      ),
    );
  }
}
