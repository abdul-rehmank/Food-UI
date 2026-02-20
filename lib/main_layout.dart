import 'package:flutter/material.dart';
// import 'package:food_app/theme/theme.dart';
import 'home.dart';
import 'search.dart';
import 'account.dart';



class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
  const Home(),
  const SearchPage(),
  const Center(child: Text('Notifications')),
  AccountPage(),
];



  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      // Floating Crown Button
      floatingActionButton: FloatingActionButton(
        foregroundColor: Colors.transparent,
        onPressed: () {},
        backgroundColor: const Color(0xff0B2C2D),
        elevation: 0,
        child: Image.asset(
          'assets/images/creator/Chef.png',
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

      //  Bottom Navigation Bar
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.home_outlined,
                index: 0,
              ),
              _buildNavItem(
                icon: Icons.search_outlined,
                index: 1,
              ),
              const SizedBox(width: 40), // space for crown FAB
              _buildNavItem(
                icon: Icons.notifications_none,
                index: 2,
              ),
              _buildNavItem(
                icon: Icons.person_outline,
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;

    return IconButton(
      onPressed: () => _onItemTapped(index),
      icon: Icon(
        icon,
        color: isSelected
            ? const Color(0xff77C4C7)
            : Colors.grey,
      ),
    );
  }
}
