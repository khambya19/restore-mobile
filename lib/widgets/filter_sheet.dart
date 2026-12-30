import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../theme/theme_data.dart';
import 'app_chip.dart';

const _conditions = ['Like New', 'Good', 'Fair', 'Needs Repair'];
const _distances = [
  '5 km',
  '10 km',
  '25 km',
  '50 km',
  '100 km',
  'Anywhere in Nepal',
];
const _labelStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w700,
  color: kText,
);

class FilterSheet extends StatelessWidget {
  const FilterSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Expanded(child: Text('Filters', style: kSectionStyle)),
                Text('Reset', style: kGreenStyle),
              ],
            ),
            const SizedBox(height: 18),
            const Row(
              children: [
                Expanded(child: Text('Price range', style: _labelStyle)),
                Text('Rs. 30,000 – 80,000', style: kGreenStyle),
              ],
            ),
            const SizedBox(height: 10),
            _priceSlider(),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _priceBox('Min', '30,000')),
                const SizedBox(width: 12),
                Expanded(child: _priceBox('Max', '80,000')),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Condition', style: _labelStyle),
            const SizedBox(height: 8),
            _chips(_conditions, 'Good'),
            const SizedBox(height: 18),
            const Text('Distance', style: _labelStyle),
            const SizedBox(height: 8),
            _chips(_distances, '25 km'),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kPrimary,
                      side: const BorderSide(color: kPrimary),
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () {},
                    child: const Text('Clear all'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Show ${products.length} results'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceSlider() {
    return Row(
      children: [
        Expanded(flex: 15, child: _line(kBorder)),
        _dot(),
        Expanded(flex: 50, child: _line(kPrimary)),
        _dot(),
        Expanded(flex: 35, child: _line(kBorder)),
      ],
    );
  }

  Widget _line(Color color) => Container(height: 4, color: color);

  Widget _dot() {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: kPrimary, width: 2),
      ),
    );
  }

  Widget _priceBox(String label, String price) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: kCardDecoration,
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: kGrey)),
          ),
          Text(price, style: _labelStyle),
        ],
      ),
    );
  }

  Widget _chips(List<String> names, String selected) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final name in names) AppChip(name, isSelected: name == selected),
      ],
    );
  }
}
