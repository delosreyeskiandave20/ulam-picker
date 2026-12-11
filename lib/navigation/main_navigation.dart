import 'package:flutter/material.dart';

import '../screens/categories_screen.dart';
import '../screens/dishes_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/history_screen.dart';
import '../screens/home_screen.dart';

/// One tab in the bottom navigation bar.
class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.screen,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget screen;
}

/// App shell: shows the selected screen above a bottom navigation bar.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  static const List<_NavItem> _items = [
    _NavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      screen: HomeScreen(),
    ),
    _NavItem(
      label: 'Dishes',
      icon: Icons.restaurant_menu_outlined,
      selectedIcon: Icons.restaurant_menu,
      screen: DishesScreen(),
    ),
    _NavItem(
      label: 'Categories',
      icon: Icons.category_outlined,
      selectedIcon: Icons.category,
      screen: CategoriesScreen(),
    ),
    _NavItem(
      label: 'History',
      icon: Icons.history_outlined,
      selectedIcon: Icons.history,
      screen: HistoryScreen(),
    ),
    _NavItem(
      label: 'Favorites',
      icon: Icons.favorite_border,
      selectedIcon: Icons.favorite,
      screen: FavoritesScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps each screen's state (scroll position, etc.)
      // when switching tabs.
      body: IndexedStack(
        index: _currentIndex,
        children: [for (final item in _items) item.screen],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          for (final item in _items)
            NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.selectedIcon),
              label: item.label,
            ),
        ],
      ),
    );
  }
}
