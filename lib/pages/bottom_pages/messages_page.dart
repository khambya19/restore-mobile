import 'package:material_ui/material_ui.dart';

import '../../models/message.dart';
import '../../theme/theme_data.dart';
import '../../widgets/layouts.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TabLayout(
      children: [
        const Text('Messages', style: kTitleStyle),
        const SizedBox(height: 16),
        for (final message in messages) _messageCard(message),
      ],
    );
  }

  Widget _messageCard(Message message) {
    final weight = message.unread ? FontWeight.w700 : FontWeight.w400;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: kCardDecoration,
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: kMint,
            child: Text(
              message.name[0],
              style: const TextStyle(
                color: kPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: kText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: message.unread ? kText : kGrey,
                    fontWeight: weight,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                message.time,
                style: const TextStyle(fontSize: 12, color: kGrey),
              ),
              const SizedBox(height: 8),
              Badge(isLabelVisible: message.unread, smallSize: 10),
            ],
          ),
        ],
      ),
    );
  }
}
