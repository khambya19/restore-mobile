import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class LinkRow extends StatelessWidget {
  const LinkRow({
    super.key,
    required this.prompt,
    required this.link,
    required this.onTap,
  });

  final String prompt;
  final String link;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(prompt, style: const TextStyle(fontSize: 15, color: kGrey)),
        TextButton(onPressed: onTap, child: Text(link)),
      ],
    );
  }
}
