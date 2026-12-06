import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/screens/auth/driver_login_form.dart';
import 'package:sahayatra/screens/auth/parent_login_form.dart';
import 'package:sahayatra/core/widgets/app_button_segmented.dart';
import 'package:sahayatra/core/widgets/brand_header.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum Role { parent, driver }

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: _LoginStateFulForm(),
      ),
    );
  }
}

class _LoginStateFulForm extends StatefulWidget {
  @override
  State<_LoginStateFulForm> createState() => _LoginStateFulFormState();
}

class _LoginStateFulFormState extends State<_LoginStateFulForm> {
  Role _role = Role.parent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header
        _Hero(),

        const SizedBox(height: 20),

        // Body section
        Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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

              const SizedBox(height: 20),

              // Form
              _role == Role.parent
                  ? const ParentLoginForm()
                  : const DriverLoginForm(),
            ],
          ),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return BrandHeader(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      glyphs: const [
        (Icons.directions_bus_rounded, Alignment(0.95, -0.55), 112, 0.18),
        (Icons.location_on_rounded, Alignment(-0.9, -0.7), 72, -0.2),
        (Icons.route_rounded, Alignment(-0.75, 0.85), 88, 0.1),
        (Icons.school_rounded, Alignment(0.7, 0.9), 64, -0.12),
      ],
      builder: (context, foreground) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 25),
          // App icon in a container
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: foreground.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: foreground.withValues(alpha: 0.2),
                width: 1.5,
              ),
            ),

            child: SvgPicture.asset(
              "assets/images/sahayatra_logo.svg",
              width: 55,
              height: 55,
              fit: BoxFit.contain,
              colorFilter: ColorFilter.mode(
                foreground,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Title
          Text(
            "SahaYatra",
            style: Theme.of(context).textTheme.displaySmall
                ?.copyWith(color: foreground),
          ),
          const SizedBox(height: 4),
          Text(
            "Know where the bus is.",
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: foreground.withValues(alpha: 0.85)),
          ),
        ],
      ),
    );
  }
}
