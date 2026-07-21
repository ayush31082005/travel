import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/widgets/custom_button.dart';

class OtpScreen extends StatelessWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: '123456');
    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('Enter the OTP sent to $email'),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 28, letterSpacing: 10),
              decoration: const InputDecoration(hintText: '------'),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'Verify & Continue',
              onPressed: () =>
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.main,
                    (_) => false,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
