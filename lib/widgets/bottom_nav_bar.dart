import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onAdd,
    required this.messageCount,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;
  final int messageCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: kBorder)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _item(0, Icons.home_outlined, 'Home'),
              _item(1, Icons.search, 'Browse'),
              Expanded(child: _addButton()),
              _item(
                2,
                Icons.chat_bubble_outline,
                'Messages',
                badge: messageCount,
              ),
              _item(3, Icons.person_outline, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addButton() {
    return Transform.translate(
      offset: const Offset(0, -10),
      child: FloatingActionButton(
        tooltip: 'Sell',
        elevation: 0,
        backgroundColor: kAccent,
        foregroundColor: Colors.white,
        shape: const CircleBorder(
          side: BorderSide(color: Colors.white, width: 4),
        ),
        onPressed: onAdd,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _item(int index, IconData icon, String label, {int badge = 0}) {
    final isSelected = index == currentIndex;
    final color = isSelected ? kPrimary : kGrey;

    return Expanded(
      child: InkResponse(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Badge(
              isLabelVisible: badge > 0,
              label: Text('$badge'),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
