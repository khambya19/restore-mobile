import 'package:material_ui/material_ui.dart';

import '../widgets.dart';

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
    return const Scaffold(
      backgroundColor: kPrimary,
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Logo(size: 64, white: true),
          SizedBox(height: 12),
          Text('Buy and sell electronics around Nepal',
              style: TextStyle(color: Colors.white70, fontSize: 16)),
        ]),
      ),
    );
  }
}