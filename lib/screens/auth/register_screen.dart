import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/routes.dart';
import '../../core/utils/validator.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../providers/auth_provider.dart';
import 'otp_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    final success = await context
        .read<AuthProvider>()
        .register(name.text, email.text, password.text);
    if (!mounted || !success) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OtpScreen(email: email.text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Create account',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
              ),
              const Text('Start planning your next adventure.'),
              const SizedBox(height: 28),
              CustomTextField(
                controller: name,
                label: 'Full name',
                icon: Icons.person_outline,
                validator: Validator.requiredField,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: email,
                label: 'Email',
                icon: Icons.email_outlined,
                validator: Validator.email,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: password,
                label: 'Password',
                icon: Icons.lock_outline,
                obscureText: true,
                validator: Validator.password,
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Create Account',
                loading: auth.isLoading,
                onPressed: submit,
              ),
              TextButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, AppRoutes.login),
                child: const Text('Already registered? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
