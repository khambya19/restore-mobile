import 'package:material_ui/material_ui.dart';

import '../widgets.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  static const _items = [
    (Icons.phone_iphone, 'Buy electronics', 'Find used phones, laptops and more across Nepal.'),
    (Icons.sell_outlined, 'Sell in minutes', 'Add a photo, set your price, and you\'re listed.'),
    (Icons.verified_user_outlined, 'Deal safely', 'Chat with real people and meet nearby.'),
  ];

  bool get _last => _page == _items.length - 1;

  void _next() => _last
      ? Navigator.pushReplacementNamed(context, '/login')
      : _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [
        if (!_last)
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
            child: const Text('Skip'),
          ),
      ]),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(28, 0, 28, 32),
        child: Column(children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (i) => setState(() => _page = i),
              children: [
                for (final (icon, title, text) in _items)
                  Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    CircleAvatar(
                      radius: 90,
                      backgroundColor: kPrimary.withValues(alpha: .12),
                      child: Icon(icon, size: 80, color: kPrimary),
                    ),
                    const SizedBox(height: 40),
                    Text(title,
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: kText)),
                    const SizedBox(height: 12),
                    Text(text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16, color: kGrey, height: 1.5)),
                  ]),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < _items.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.all(4),
                  width: i == _page ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _page ? kPrimary : kBorder,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _next, child: Text(_last ? 'Get started' : 'Next')),
        ]),
      ),
    );
  }
}