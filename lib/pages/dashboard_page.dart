import 'package:material_ui/material_ui.dart';

import '../models/message.dart';
import '../widgets/bottom_nav_bar.dart';
import 'bottom_pages/browse_page.dart';
import 'bottom_pages/home_page.dart';
import 'bottom_pages/messages_page.dart';
import 'bottom_pages/profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _index = 0;

  void _openTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomePage(onOpenBrowse: () => _openTab(1)),
          BrowsePage(onBack: () => _openTab(0)),
          const MessagesPage(),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _index,
        onTap: _openTab,
        onAdd: () => Navigator.pushNamed(context, '/sell'),
        messageCount: messages.where((m) => m.unread).length,
      ),
    );
  }
}
