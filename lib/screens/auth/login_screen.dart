import 'package:material_ui/material_ui.dart';

enum Role { parent, driver }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Role _role = Role.parent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SegmentedButton<Role>(
                  showSelectedIcon: true,
                  segments: const [
                    ButtonSegment(
                      value: Role.parent,
                      label: Text('Parent'),
                      icon: Icon(Icons.family_restroom),
                    ),
                    ButtonSegment(
                      value: Role.driver,
                      label: Text('Driver'),
                      icon: Icon(Icons.directions_bus),
                    ),
                  ],
                  selected: {_role},
                  onSelectionChanged: (value) {
                    setState(() {
                      _role = value.first;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
