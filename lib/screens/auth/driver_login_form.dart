import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';
import 'package:sahayatra/core/utils/validators.dart';
import 'package:sahayatra/core/widgets/app_button.dart';
import 'package:sahayatra/core/widgets/app_text_field.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class DriverLoginForm extends StatefulWidget {
  const DriverLoginForm({super.key});

  @override
  State<DriverLoginForm> createState() => _DriverLoginFormState();
}

class _DriverLoginFormState extends State<DriverLoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _pinController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _codeController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    // TODO: login API call
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() => _isLoading = false);

    context.goNamed(AppRoute.driverHome.name);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _codeController,
            labelText: "Driver code",
            prefixText: "D ",
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            validator: compose([
              requiredText(message: "Driver code can't be empty"),
              digitsOnly(),
              minLength(6),
            ]),
          ),

          const SizedBox(height: AppSpacing.lg),

          AppTextField(
            controller: _pinController,
            labelText: "PIN",
            keyboardType: TextInputType.number,
            obscureText: true,
            validator: compose([
              requiredText(message: "PIN can't be empty"),
              digitsOnly(),
            ]),
          ),

          const SizedBox(height: AppSpacing.xl),

          AppButton(
            labelText: "Login",
            onPressed: _isLoading ? null : _login,
            isLoading: _isLoading,
            loadingText: "Logging in...",
          ),
        ],
      ),
    );
  }
}
