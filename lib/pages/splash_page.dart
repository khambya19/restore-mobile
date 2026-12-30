import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';
import '../widgets/logo.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimary,
      body: Stack(
        children: [
          Positioned(top: -90, right: -90, child: _circle(280)),
          Positioned(bottom: -120, left: -100, child: _circle(340)),
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Logo(size: 72, white: true),
                SizedBox(height: 20),
                Text(
                  'Buy and sell electronics around Nepal',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: kMint, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: kAccent.withValues(alpha: .35),
        shape: BoxShape.circle,
      ),
    );
  }
}
