import 'package:flutter/material.dart';

import '../screens/categories_screen.dart';
import '../screens/dishes_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/history_screen.dart';
import '../screens/home_screen.dart';

/// One tab in the bottom navigation bar.
class NavTab {
  const NavTab({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Tabs in display order. Index 0 is Home.
const List<NavTab> navTabs = [
  NavTab(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
  NavTab(
    label: 'Dishes',
    icon: Icons.restaurant_menu_outlined,
    selectedIcon: Icons.restaurant_menu,
  ),
  NavTab(
    label: 'Categories',
    icon: Icons.category_outlined,
    selectedIcon: Icons.category,
  ),
  NavTab(
    label: 'History',
    icon: Icons.history_outlined,
    selectedIcon: Icons.history,
  ),
  NavTab(
    label: 'Favorites',
    icon: Icons.favorite_border,
    selectedIcon: Icons.favorite,
  ),
];

/// App shell: shows the selected screen above a bottom navigation bar.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  void _selectTab(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(onOpenTab: _selectTab),
      const DishesScreen(),
      const CategoriesScreen(),
      const HistoryScreen(),
      const FavoritesScreen(),
    ];

    return Scaffold(
      // IndexedStack keeps each screen's state (scroll position, etc.)
      // when switching tabs.
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _selectTab,
        destinations: [
          for (final tab in navTabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selectedIcon),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}
