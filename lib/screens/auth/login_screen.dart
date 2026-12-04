import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/screens/auth/driver_login_form.dart';
import 'package:sahayatra/screens/auth/parent_login_form.dart';
import 'package:sahayatra/widgets/app_button_segmented.dart';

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
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 48),
              // TODO: Branding

              const SizedBox(height: 40),

              // Role selector
              AppButtonSegmented<Role>(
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
                  setState(() => _role = value.first);
                },
              ),

              const SizedBox(height: 24),

              // Form
              _role == Role.parent
                  ? const ParentLoginForm()
                  : const DriverLoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}
