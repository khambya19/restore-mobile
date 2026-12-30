import 'package:material_ui/material_ui.dart';

import '../../theme/theme_data.dart';
import '../../widgets/layouts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _logout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return TabLayout(
      children: [
        const Text('Profile', style: kTitleStyle),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: kCardDecoration.copyWith(
            color: kPrimary,
            border: Border.all(color: kPrimary),
          ),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: kMint,
                child: Icon(Icons.person, size: 44, color: kPrimary),
              ),
              SizedBox(height: 12),
              Text('Ankit Gautam', style: kHeaderStyle),
              SizedBox(height: 2),
              Text('Ankit@example.com', style: TextStyle(color: kMint)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: kCardDecoration,
          child: Column(
            children: [
              _row(Icons.sell_outlined, 'Items for sale', '0'),
              _row(Icons.location_on_outlined, 'Location', 'Birgunj, Parsa'),
              _row(Icons.phone_outlined, 'Phone', '98XXXXXXXX'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () => _logout(context),
          icon: const Icon(Icons.logout),
          label: const Text('Log out'),
        ),
      ],
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: kPrimary),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 15, color: kText)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 15, color: kGrey),
            ),
          ),
        ],
      ),
    );
  }
}
