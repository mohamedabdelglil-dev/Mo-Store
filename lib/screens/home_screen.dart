import 'package:flutter/material.dart';
import '../models.dart';
import 'categories_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final state = AppStateWidget.of(context);
    final tabs = [
      const CategoriesScreen(),
      const CartScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${state.currentUser}'),
        actions: [
          IconButton(
              onPressed: () => state.toggleTheme(),
              tooltip: 'Toggle light/dark',
              icon: Icon(state.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode)),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Center(child: Text('Items: ${state.cartItemCount()}')),
          )
        ],
      ),
      body: tabs[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
