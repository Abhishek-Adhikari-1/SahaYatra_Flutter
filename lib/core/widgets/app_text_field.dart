import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.keyboardType,
    this.validator,
    this.prefixText,
    this.textInputAction,
    this.maxLength,
    this.counterText,
    this.obscureText = false,
    this.enabled,
    this.autofocus = false,
    this.autofillHints,
  });

  final TextEditingController controller;
  final String labelText;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final String? prefixText;
  final TextInputAction? textInputAction;
  final int? maxLength;
  final String? counterText;
  final bool obscureText;
  final bool? enabled;
  final bool autofocus;
  final Iterable<String>? autofillHints;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLength: maxLength,
      enabled: enabled,
      autofocus: autofocus,
      autofillHints: autofillHints,
      obscureText: obscureText,
      decoration: InputDecoration(
        counterText: counterText,
        border: const OutlineInputBorder(
          borderRadius: AppRadius.all,
        ),
        labelText: labelText,
        prefixText: prefixText,
      ),
      validator: validator,
    );
  }
}
