import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';
import '../widgets/logo.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  static const _items = [
    (
      Icons.phone_iphone,
      'Buy electronics',
      'Find used phones, laptops and more across Nepal.',
    ),
    (
      Icons.sell_outlined,
      'Sell in minutes',
      'Add a photo, set your price, and you\'re listed.',
    ),
    (
      Icons.verified_user_outlined,
      'Deal safely',
      'Chat with real people and meet nearby.',
    ),
  ];

  bool get _last => _page == _items.length - 1;

  void _openLogin() => Navigator.pushReplacementNamed(context, '/login');

  void _next() => _last
      ? _openLogin()
      : _controller.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackground,
        shape: const Border(),
        titleSpacing: 24,
        title: const Logo(size: 32),
        actions: [
          if (!_last)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: TextButton(
                onPressed: _openLogin,
                child: const Text('Skip'),
              ),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  for (final (icon, title, text) in _items)
                    _slide(icon, title, text),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                for (var i = 0; i < _items.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.only(right: 8),
                    width: i == _page ? 28 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page ? kPrimary : kBorder,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _next,
              child: Text(_last ? 'Get started' : 'Next'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _slide(IconData icon, String title, String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kMint,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Container(
              width: 160,
              height: 160,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: kShadow,
              ),
              child: Icon(icon, size: 76, color: kPrimary),
            ),
          ),
        ),
        const SizedBox(height: 28),
        Text(title, style: kTitleStyle),
        const SizedBox(height: 8),
        Text(text, style: kSubtitleStyle),
      ],
    );
  }
}
