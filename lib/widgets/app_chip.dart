import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class AppChip extends StatelessWidget {
  const AppChip(this.label, {super.key, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? kPrimary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? kPrimary : kBorder),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          color: isSelected ? Colors.white : kText,
        ),
      ),
    );
  }
}
