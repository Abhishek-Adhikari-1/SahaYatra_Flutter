import 'package:material_ui/material_ui.dart';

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

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLength: maxLength,
      obscureText: obscureText,
      decoration: InputDecoration(
        counterText: counterText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(15),
          ),
        ),
        labelText: labelText,
        prefixText: prefixText,
      ),
      validator: validator,
    );
  }
}
