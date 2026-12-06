import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/core/utils/validators.dart';
import 'package:sahayatra/core/widgets/app_button.dart';
import 'package:sahayatra/core/widgets/app_text_field.dart';

class ParentLoginForm extends StatefulWidget {
  const ParentLoginForm({super.key});

  @override
  State<ParentLoginForm> createState() => _ParentLoginFormState();
}

class _ParentLoginFormState extends State<ParentLoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool _isLoading = false;
  bool _otpSent = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    // TODO: send otp API call
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isLoading = false;
        _otpSent = true;
      });
    }
  }

  Future<void> _verifyOtp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    // TODO: verify otp API call
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      // TODO: Navigate on success
    }
  }

  void _changeNumber() {
    setState(() {
      _otpSent = false;
      _otpController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _phoneController,
            labelText: "Mobile number",
            keyboardType: TextInputType.phone,
            prefixText: "+977 ",
            textInputAction: TextInputAction.next,
            enabled: !_otpSent,
            maxLength: 10,
            counterText: "",
            validator: compose([
              requiredText(message: "Mobile number can't be empty"),
              digitsOnly(),
              phoneNumberValidator(),
            ]),
          ),

          if (_otpSent) ...[
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              controller: _otpController,
              labelText: "Enter OTP",
              keyboardType: TextInputType.number,
              maxLength: 6,
              autofocus: true,
              autofillHints: const [AutofillHints.oneTimeCode],
              validator: compose([
                requiredText(message: "OTP can't be empty"),
                digitsOnly(),
                minLength(6),
              ]),
            ),
          ],

          const SizedBox(height: AppSpacing.xl),

          _otpSent
              ? AppButton(
                  labelText: "Verify OTP",
                  onPressed: _isLoading ? null : _verifyOtp,
                  isLoading: _isLoading,
                  loadingText: "Verifying...",
                )
              : AppButton(
                  labelText: "Send Code",
                  onPressed: _isLoading ? null : _sendOtp,
                  isLoading: _isLoading,
                  loadingText: "Sending...",
                ),

          if (_otpSent)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.md),
              child: Center(
                child: TextButton(
                  onPressed: _isLoading ? null : _changeNumber,
                  child: const Text("Change number"),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
