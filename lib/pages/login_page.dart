import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';
import '../widgets/app_field.dart';
import '../widgets/layouts.dart';
import '../widgets/link_row.dart';
import '../widgets/logo.dart';
import '../widgets/validators.dart';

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
    Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false);
  }

  void _signup() => Navigator.pushNamed(context, '/signup');

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      header: const Column(
        children: [
          SizedBox(height: 12),
          Logo(size: 52, white: true),
          SizedBox(height: 16),
          Text(
            'Namaste, welcome back',
            textAlign: TextAlign.center,
            style: kHeaderStyle,
          ),
        ],
      ),
      formKey: _form,
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: kBackground,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              _tab('Login', active: true),
              _tab('Register', onTap: _signup),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AppField(
          'Email or phone number',
          hint: 'you@example.com or 98XXXXXXXX',
          icon: Icons.person_outline,
          keyboard: TextInputType.emailAddress,
          validator: requiredField(
            'Email or phone',
            (v) => isEmail(v) == null || isPhone(v) == null
                ? null
                : 'Enter a valid email or phone',
          ),
        ),
        AppField(
          'Password',
          hint: 'Enter your password',
          icon: Icons.lock_outline,
          password: true,
          validator: requiredField(
            'Password',
            (v) => v.length < 6 ? 'At least 6 characters' : null,
          ),
        ),
        Row(
          children: [
            Checkbox(
              value: _remember,
              onChanged: (v) => setState(() => _remember = v!),
            ),
            const Text('Remember me', style: TextStyle(color: kGrey)),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: _login, child: const Text('Login')),
        const SizedBox(height: 20),
        const Row(
          children: [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('or', style: TextStyle(color: kGrey)),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 8),
        LinkRow(
          prompt: 'New to ReStore?',
          link: 'Create an account',
          onTap: _signup,
        ),
      ],
    );
  }

  Widget _tab(String label, {bool active = false, VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? kPrimary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : kGrey,
            ),
          ),
        ),
      ),
    );
  }
}
