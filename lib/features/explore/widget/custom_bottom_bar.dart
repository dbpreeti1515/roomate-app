import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roomate/features/chat/views/screen/chat_screen.dart';
import 'package:roomate/features/chateDetailScreen/views/chate_detail_screen_view.dart';
import 'package:roomate/features/profile_screen/view/screen/profile_screen.dart';
import '../../liked_user/view/liked_users_screen.dart';
import '../view/screen/explore_screen.dart';

class CustomBottomNavBar extends StatefulWidget {
  @override
  _CustomBottomNavBarState createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;

  // List of screens to navigate to
  final List<Widget> _screens = [
    ExploreScreen(),       // Explore Screen
    LikedUsersScreen(),
    ChatScreen(),  // Explore Screen
    ProfileScreen(),    // Liked Users Screen
    // MessagesScreen(),      // Messages Screen
    // ProfileScreen(),       // Profile Screen
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex], // Show the currently selected screen
      bottomNavigationBar: BottomNavigationBar(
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
      ),
    );
  }
}
