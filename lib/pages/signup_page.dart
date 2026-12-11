import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../widgets.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  bool _agreed = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _create() {
    if (!_form.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the Terms and Privacy Policy'),
        ),
      );
      return;
    }
   
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account created! Please log in.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const link = TextStyle(color: kPrimary, fontWeight: FontWeight.w700);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Create your account',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: kText,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Buy and sell electronics around Nepal',
                style: TextStyle(fontSize: 16, color: kGrey),
              ),
              const SizedBox(height: 24),

              AppField(
                'Full name',
                hint: 'Your full name',
                icon: Icons.person_outline,
                validator: requiredField(
                  'Full name',
                  (v) => v.length < 3 ? 'Enter your full name' : null,
                ),
              ),
              AppField(
                'Email',
                hint: 'you@example.com',
                keyboard: TextInputType.emailAddress,
                validator: requiredField('Email', isEmail),
              ),
              AppField(
                'Phone number',
                hint: '98XXXXXXXX',
                keyboard: TextInputType.phone,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                prefix: const Padding(
                  padding: EdgeInsets.fromLTRB(20, 18, 12, 18),
                  child: Text(
                    'NP +977  |',
                    style: TextStyle(fontSize: 16, color: kGrey),
                  ),
                ),
                validator: requiredField('Phone number', isPhone),
              ),
              AppField(
                'Password',
                controller: _password,
                hint: 'At least 8 characters',
                password: true,
                validator: requiredField(
                  'Password',
                  (v) => v.length < 8 ? 'At least 8 characters' : null,
                ),
              ),
              AppField(
                'Confirm password',
                hint: 'Re-enter your password',
                password: true,
                validator: requiredField(
                  'Confirm password',
                  (v) => v != _password.text.trim()
                      ? 'Passwords do not match'
                      : null,
                ),
              ),

              Row(
                children: [
                  Checkbox(
                    value: _agreed,
                    onChanged: (v) => setState(() => _agreed = v!),
                  ),
                  const Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'I agree to the ',
                        children: [
                          TextSpan(text: 'Terms', style: link),
                          TextSpan(text: ' and '),
                          TextSpan(text: 'Privacy Policy', style: link),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _create,
                child: const Text('Create account'),
              ),
              const SizedBox(height: 8),
              linkRow(
                'Already have an account?',
                'Login',
                () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
