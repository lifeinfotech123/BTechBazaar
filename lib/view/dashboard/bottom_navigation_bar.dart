import 'dart:ui';

import 'package:btech_bazaar/view/dashboard/profile_Screen.dart';
import 'package:btech_bazaar/view/dashboard/services_screen.dart';
import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:flutter/material.dart';
// import 'package:zemkart/view/dashboard/profile_Screen.dart';

import '../../resources/ImageAssets/ImageAssets.dart';
import 'vendors_screen.dart';
import 'cart_Screen.dart';
import 'home_screen.dart';


class ModernBottomNavigationBar extends StatefulWidget {
  const ModernBottomNavigationBar({super.key});

  @override
  State<ModernBottomNavigationBar> createState() =>
      _ModernBottomNavigationBarState();
}

class _ModernBottomNavigationBarState extends State<ModernBottomNavigationBar>
    with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animationController;

  final List<Widget> _screens = [
    HomeScreen(),
    const VendorsScreen(),
     ServicesScreen(),
    const ProfileScreen(),
  ];

  final List<NavigationItem> _navItems = [
    NavigationItem(
      activeIcon: ImageAssets.home,
      inactiveIcon: ImageAssets.unhome,
      label: 'Home',
      color: Color(0xFF6C5CE7),
    ),
    NavigationItem(
      activeIcon: ImageAssets.unvendor,
      inactiveIcon: ImageAssets.vendor,
      label: 'Vendors',
      color: Color(0xFF00B894),
    ),
    NavigationItem(
      activeIcon: ImageAssets.services,
      inactiveIcon: ImageAssets.unservices,
      label: 'Services',
      color: Color(0xFFE17055),
    ),
    NavigationItem(
      activeIcon: ImageAssets.profile,
      inactiveIcon: ImageAssets.unprofile,
      label: 'Profile',
      color: Color(0xFF0984E3),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.1),
              blurRadius: 1,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 85, // Increased from 75 to 85
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.2),
                    Colors.white.withOpacity(0.1),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _navItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  final isSelected = index == _currentIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentIndex = index;
                      });
                      _animationController.forward().then((_) {
                        _animationController.reverse();
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6), // Reduced padding
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: isSelected
                            ? item.color.withOpacity(0.2)
                            : Colors.transparent,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center, // Added center alignment
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            transform: Matrix4.identity()
                              ..scale(isSelected ? 1.2 : 1.0),
                            child: Image.asset(
                              isSelected
                                  ? item.activeIcon
                                  : item.inactiveIcon,
                              height: 22, // Reduced from 24 to 22
                              width: 22,  // Reduced from 24 to 22
                              color: isSelected
                                  ? item.color
                                  : Colors.grey[400],
                            ),
                          ),

                          const SizedBox(height: 2), // Reduced from 4 to 2

                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 300),
                            style: TextStyle(
                              color:
                              isSelected ? item.color : Colors.grey[400],
                              fontSize: isSelected ? 11 : 9, // Slightly reduced font sizes
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                            child: Text(item.label),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NavigationItem {
  final String activeIcon;
  final String inactiveIcon;
  final String label;
  final Color color;

  NavigationItem({
    required this.activeIcon,
    required this.inactiveIcon,
    required this.label,
    required this.color,
  });
}
