import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class SearchBox extends StatelessWidget {
  const SearchBox({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(23),
      ),
      child: Row(
        children: [
          Icon(Icons.search, size: 20, color: text == null ? kGrey : kText),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text ?? 'Search electronics in ReStore',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: text == null ? kGrey : kText,
              ),
            ),
          ),
          if (text != null) const Icon(Icons.close, size: 20, color: kGrey),
        ],
      ),
    );
  }
}
