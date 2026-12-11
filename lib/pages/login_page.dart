import 'package:material_ui/material_ui.dart';

import '../widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  bool _remember = false;

  void _login() {
    if (!_form.currentState!.validate()) return;
    // Sprint 1: no backend yet. Call your login API here.
    Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false);
  }

  void _signup() => Navigator.pushNamed(context, '/signup');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Form(
            key: _form,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Center(child: Logo()),
              const SizedBox(height: 20),
              const Text('Namaste, welcome back',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: kText)),
              const SizedBox(height: 40),

              // Login | Register tabs
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                    color: const Color(0xFFF0F2F4), borderRadius: BorderRadius.circular(14)),
                child: Row(children: [
                  _tab('Login', active: true),
                  _tab('Register', onTap: _signup),
                ]),
              ),
              const SizedBox(height: 28),

              AppField('Email or phone number',
                  hint: 'you@example.com or 98XXXXXXXX',
                  icon: Icons.person_outline,
                  keyboard: TextInputType.emailAddress,
                  validator: requiredField('Email or phone',
                      (v) => isEmail(v) == null || isPhone(v) == null ? null : 'Enter a valid email or phone')),
              AppField('Password',
                  hint: 'Enter your password',
                  icon: Icons.lock_outline,
                  password: true,
                  validator: requiredField('Password', (v) => v.length < 6 ? 'At least 6 characters' : null)),

              Row(children: [
                Checkbox(value: _remember, onChanged: (v) => setState(() => _remember = v!)),
                const Text('Remember me', style: TextStyle(fontSize: 16, color: kGrey)),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text('Forgot password?',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ]),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _login, child: const Text('Login')),
              const SizedBox(height: 24),
              const Row(children: [
                Expanded(child: Divider()),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('or', style: TextStyle(color: kGrey))),
                Expanded(child: Divider()),
              ]),
              const SizedBox(height: 12),
              linkRow('New to ReStore?', 'Create an account', _signup),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _tab(String label, {bool active = false, VoidCallback? onTap}) => Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(label,
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600, color: active ? kPrimary : kGrey)),
          ),
        ),
      );
}