import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatefulWidget {
  @override
  _CustomBottomNavBarState createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex,
      selectedItemColor: Colors.teal,  // Teal color for selected item
      unselectedItemColor: Colors.grey, // Grey for unselected items
      onTap: _onItemTapped,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: [
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/svg/explore.svg',  // Your Explore icon path
            color: _selectedIndex == 0 ? Colors.teal : Colors.grey,
          ),
          label: 'Explore',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/svg/liked_users.svg',  // Your Liked Users icon path
            color: _selectedIndex == 1 ? Colors.teal : Colors.grey,
          ),
          label: 'Liked Users',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/svg/messages.svg',  // Your Messages icon path
            color: _selectedIndex == 2 ? Colors.teal : Colors.grey,
          ),
          label: 'Messages',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/svg/profile.svg',  // Your Profile icon path
            color: _selectedIndex == 3 ? Colors.teal : Colors.grey,
          ),
          label: 'Profile',
        ),
      ],
    );
  }
}
