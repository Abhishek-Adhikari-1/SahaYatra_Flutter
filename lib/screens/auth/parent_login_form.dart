import 'package:material_ui/material_ui.dart';

class ParentLoginForm extends StatefulWidget {
  const ParentLoginForm({super.key});

  @override
  State<ParentLoginForm> createState() => _ParentLoginFormState();
}

class _ParentLoginFormState extends State<ParentLoginForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
      ),
    );
  }
}
