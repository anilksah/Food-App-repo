import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_customer/shared/widgets/buttons/primary_button.dart';
import 'package:food_delivery_customer/shared/widgets/inputs/custom_text_field.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify OTP'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              
              // Title
              Text(
                'Verification Code',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              
              // Subtitle
              Text(
                'We sent a 6-digit code to ${widget.phoneNumber}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
              ),
              const SizedBox(height: 48),
              
              // OTP input
              CustomTextField(
                label: 'OTP Code',
                controller: _otpController,
                keyboardType: TextInputType.number,
                hint: '000000',
                prefixIcon: const Icon(Icons.lock_outline),
              ),
              const SizedBox(height: 32),
              
              // Verify button
              PrimaryButton(
                label: 'Verify & Continue',
                onPressed: () {
                  if (_otpController.text.length == 6) {
                    context.go('/home');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter a valid 6-digit code')),
                    );
                  }
                },
              ),
              const SizedBox(height: 16),
              
              // Resend OTP
              Center(
                child: TextButton(
                  onPressed: () {
                    // TODO: Implement resend OTP
                  },
                  child: const Text('Resend OTP'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
