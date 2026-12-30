import 'package:material_ui/material_ui.dart';

import '../../models/product.dart';
import '../../theme/theme_data.dart';
import '../../widgets/filter_sheet.dart';
import '../../widgets/layouts.dart';
import '../../widgets/product_widgets.dart';
import '../../widgets/search_box.dart';

class BrowsePage extends StatefulWidget {
  const BrowsePage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<BrowsePage> createState() => _BrowsePageState();
}

class _BrowsePageState extends State<BrowsePage> {
  bool _isGrid = false;

  void _openFilters() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => const FilterSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBack,
        ),
        title: const Padding(
          padding: EdgeInsets.only(right: 20),
          child: SearchBox(text: 'Laptops'),
        ),
      ),
      body: TabLayout(
        children: [
          _filterRow(),
          const SizedBox(height: 14),
          if (_isGrid)
            const ProductGrid()
          else
            for (final product in products) ProductTile(product: product),
        ],
      ),
    );
  }

  Widget _filterRow() {
    return Row(
      children: [
        GestureDetector(
          onTap: _openFilters,
          child: _pill(
            kPrimary,
            const [
              Icon(Icons.tune, size: 18, color: kPrimary),
              SizedBox(width: 6),
              Text('Filters', style: TextStyle(fontSize: 13, color: kPrimary)),
              SizedBox(width: 6),
              Badge(backgroundColor: kPrimary, label: Text('3')),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _pill(
          kBorder,
          const [
            Text('Sort: Newest', style: TextStyle(fontSize: 13, color: kText)),
            SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 18, color: kText),
          ],
        ),
        const Spacer(),
        _viewIcon(Icons.grid_view, 'Card view', true),
        const SizedBox(width: 10),
        _viewIcon(Icons.format_list_bulleted, 'List view', false),
      ],
    );
  }

  Widget _viewIcon(IconData icon, String label, bool isGrid) {
    return Tooltip(
      message: label,
      child: InkWell(
        onTap: () => setState(() => _isGrid = isGrid),
        child: SizedBox(
          height: 38,
          child: Icon(icon, size: 22, color: _isGrid == isGrid ? kPrimary : kGrey),
        ),
      ),
    );
  }

  Widget _pill(Color borderColor, List<Widget> children) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: borderColor),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}
