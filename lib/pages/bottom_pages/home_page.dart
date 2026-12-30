import 'package:material_ui/material_ui.dart';

import '../../models/category.dart';
import '../../theme/theme_data.dart';
import '../../widgets/app_chip.dart';
import '../../widgets/layouts.dart';
import '../../widgets/logo.dart';
import '../../widgets/product_widgets.dart';
import '../../widgets/search_box.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onOpenBrowse});

  final VoidCallback onOpenBrowse;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Logo(size: 34),
        actions: const [
          Icon(Icons.favorite_border, size: 26),
          SizedBox(width: 18),
          Badge(
            label: Text('3'),
            child: Icon(Icons.notifications_none, size: 26),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: TabLayout(
        children: [
          const SearchBox(),
          const SizedBox(height: 10),
          _locationBar(),
          const SizedBox(height: 10),
          _categoryChips(),
          const SizedBox(height: 8),
          Row(
            children: [
              const Expanded(
                child: Text("Today's picks", style: kSectionStyle),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerRight,
                ),
                onPressed: onOpenBrowse,
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const ProductGrid(),
        ],
      ),
    );
  }

  Widget _locationBar() {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: kMint,
        borderRadius: BorderRadius.circular(19),
      ),
      child: const Row(
        children: [
          Icon(Icons.location_on_outlined, size: 18, color: kPrimary),
          SizedBox(width: 6),
          Text('Birgunj, Parsa · 25 km', style: kGreenStyle),
          SizedBox(width: 6),
          Icon(Icons.keyboard_arrow_down, size: 18, color: kPrimary),
        ],
      ),
    );
  }

  Widget _categoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 8,
        children: [
          for (final name in categories)
            AppChip(name, isSelected: name == 'All'),
        ],
      ),
    );
  }
}
