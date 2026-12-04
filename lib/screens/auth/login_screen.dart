import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/widgets/app_button.dart';
import 'package:sahayatra/widgets/app_button_segmented.dart';
import 'package:sahayatra/widgets/app_text_field.dart';

enum Role { parent, driver }

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: _LoginStateFulForm(),
        ),
      ),
    );
  }
}

class _LoginStateFulForm extends StatefulWidget {
  @override
  State<_LoginStateFulForm> createState() => __LoginStateFulFormState();
}

class __LoginStateFulFormState extends State<_LoginStateFulForm> {
  Role _role = Role.parent;
  final _formKey = GlobalKey<FormState>();

  final _parentPhoneController = TextEditingController();
  final _parentOtpController = TextEditingController();
  // final _driverCodeController = TextEditingController();
  // final _driverPinController = TextEditingController();

  @override
  void dispose() {
    _parentPhoneController.dispose();
    _parentOtpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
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
                  setState(() {
                    _role = value.first;
                  });
                },
              ),

              Form(
                key: _formKey,
                child: Column(
                  children: _role == Role.parent ? _parentForm() : [],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _parentForm() => [
    AppTextField(
      controller: _parentPhoneController,
      labelText: "Mobile number",
    ),
    AppButton(
      labelText: "Send Code",
      onPressed: () {
        print("send code");
        // _loading = true;
      },
    ),
  ];
}
