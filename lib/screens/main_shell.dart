import 'package:data_flows_assessment/gen/assets.gen.dart';
import 'package:data_flows_assessment/screens/screens.dart';
import 'package:flutter/material.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const MallScreen(),
    Container(),
    Container(),
    Container(),
  ];

  void _onTabTapped(int index) {
    if (index < 2) {
      setState(() => _selectedIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: _buildTabBar(context),
    );
  }

  Widget _buildTabBar(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedFontSize: 13,
        unselectedFontSize: 13,
        selectedLabelStyle: const TextStyle(color: Colors.green),
        unselectedLabelStyle: const TextStyle(color: Colors.grey),
        selectedItemColor: const Color(0xff244B3A),
        unselectedItemColor: const Color(0xffCBCBCB),
        elevation: 10,
        items: [
          _buildItem(0, 'Home'),
          _buildItem(1, 'Mall'),
          _buildItem(2, 'Discover'),
          _buildItem(3, 'Inbox'),
          _buildItem(4, 'Account'),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildItem(int index, String label) {
    final active = _selectedIndex == index;

    final inactiveIcons = [
      Assets.navIconHome,
      Assets.navIconMall,
      Assets.navIconDiscover,
      Assets.navIconInbox,
      Assets.navIconAccount,
    ];

    final activeIcons = [
      Assets.navIconHomeGreen,
      Assets.navIconMallGreen,
      Assets.navIconDiscover,
      Assets.navIconInbox,
      Assets.navIconAccount,
    ];

    return BottomNavigationBarItem(
      label: label,
      icon: active
          ? activeIcons[index].image(width: 28, height: 28)
          : inactiveIcons[index].image(width: 28, height: 28),
    );
  }
}
